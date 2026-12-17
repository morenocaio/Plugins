#!/usr/bin/env python3
"""Auditoria estrutural local. Não valida verdade, pedagogia ou instalação."""
import argparse
import json
from pathlib import Path
import re
import shutil
import subprocess
import sys


def ler(path):
    return Path(path).read_text(encoding='utf-8')


def pacote(root):
    root = Path(root)
    erros = []
    try:
        a = json.loads(ler(root / 'plugin.json'))
        b = json.loads(ler(root / '.codex-plugin/plugin.json'))
    except (OSError, ValueError) as exc:
        return [f'Manifesto ilegível: {exc}']
    if not isinstance(a, dict) or not isinstance(b, dict):
        return ['Manifesto deve ser objeto JSON']
    for key in ('name', 'version', 'description', 'author'):
        if not a.get(key) or a.get(key) != b.get(key):
            erros.append(f'Identidade ausente ou divergente: {key}')
    if not re.fullmatch(r'[a-z0-9][a-z0-9-]{0,63}', str(a.get('name', ''))):
        erros.append('Nome inválido para este pacote')
    if not re.fullmatch(r'\d+\.\d+\.\d+', str(a.get('version', ''))):
        erros.append('Versão inválida para este pacote')
    if b.get('skills') != './skills/' or not (root / 'skills').is_dir():
        erros.append('skills deve apontar ao diretório ./skills/')
    try:
        i = a['extensions']['com.openai']['interface']
        if i != b['interface']:
            erros.append('Interfaces divergentes')
        for key in ('displayName','shortDescription','longDescription','developerName','category'):
            if not isinstance(i[key], str) or not i[key].strip():
                erros.append(f'Interface inválida: {key}')
    except (KeyError, TypeError):
        erros.append('Interface ausente ou inválida')
    skill = root / 'skills/layered-study-guide/SKILL.md'
    try:
        source = ler(skill)
    except OSError:
        return erros + ['SKILL.md ausente']
    if not source.startswith('---\nname: layered-study-guide\ndescription:') or '\n---\n' not in source[4:]:
        erros.append('Frontmatter inválido')
    for rel in ('ltc-br.md','metodo.md','qualidade.md','template.md','semantica-visual.md','entrega.md','perfil.md','disciplinas.md','fontes.md'):
        if not (skill.parent / 'references' / rel).is_file():
            erros.append(f'Referência ausente: {rel}')
    for rel in ('README.md','CHANGELOG.md','SECURITY.md','PRIVACY.md','NOTICE.md','CITATION.cff',
                'skills/layered-study-guide/examples/guia-raiz.md',
                'skills/layered-study-guide/examples/gabarito-raiz.md','skills/layered-study-guide/examples/casos-aceitacao.md',
                'skills/layered-study-guide/scripts/auditar.py','skills/layered-study-guide/tests/test_auditar.py'):
        if not (root / rel).is_file():
            erros.append(f'Arquivo ausente: {rel}')
    return erros


def guia(texto):
    """Checagem de um guia completo; não usar para respostas breves."""
    erros = []
    titulos = re.findall(r'^##\s+[^\n]+', texto, flags=re.M)
    for termo in ('Sumário','Rota','Dicionário','Mapa mental','Fluxograma','Prática','Revisão','Síntese','Fontes'):
        if not any(termo.casefold() in t.casefold() for t in titulos):
            erros.append(f'Seção não encontrada: {termo}')
    for termo in ('Intuitiva','Técnica controlada','Formal','Síntese do conceito','Recordação ativa'):
        if f'**{termo}' not in texto:
            erros.append(f'Bloco não encontrado: {termo}')
    if re.search(r'^#{1,6}\s+(?:\d+\s*[—.-]\s*)?(?:gabarito|respostas|soluções dos exercícios)\b', texto, re.M|re.I):
        erros.append('Possível gabarito dentro do guia')
    if re.search(r'\[(?:Título específico|Objetivo · nível assumido|Links para as seções|Termos por dependência)\b', texto):
        erros.append('Placeholder do modelo encontrado')
    return erros


def localizar(paginas, ids, excluir=()):
    resultado = {}
    for id_ in ids:
        regex = re.compile(r'^\s*(?:\d+\s*[—.–-]\s*)?' + re.escape(id_) + r'(?![\w-])', re.M)
        encontrados = [n for n, p in enumerate(paginas, 1) if n not in excluir and regex.search(p)]
        resultado[id_] = {'pagina_fisica': encontrados[0] if len(encontrados)==1 else None,
                          'candidatas': encontrados,
                          'estado': 'candidata_unica' if len(encontrados)==1 else ('ausente' if not encontrados else 'ambiguo')}
    return resultado


def paginas_pdf(pdf, ids, excluir):
    exe = shutil.which('pdftotext')
    if not exe:
        raise RuntimeError('pdftotext indisponível; confira a paginação manualmente.')
    arquivo = Path(pdf).resolve(strict=True)
    if not arquivo.is_file() or arquivo.stat().st_size > 50 * 1024 * 1024:
        raise RuntimeError('PDF não regular ou maior que 50 MiB; use recorte seguro.')
    proc = subprocess.run([exe, '-layout', str(arquivo), '-'], capture_output=True, check=True, timeout=30)
    paginas = proc.stdout.decode('utf-8', errors='replace').split('\f')
    if paginas and not paginas[-1].strip():
        paginas.pop()
    return localizar(paginas, ids, excluir)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest='modo', required=True)
    for nome in ('pacote','guia'):
        sub.add_parser(nome).add_argument('caminho')
    p = sub.add_parser('paginas'); p.add_argument('pdf'); p.add_argument('ids', nargs='+'); p.add_argument('--excluir', nargs='*', type=int, default=[])
    args = parser.parse_args()
    try:
        if args.modo == 'paginas':
            resultado = paginas_pdf(args.pdf, args.ids, args.excluir)
            print(json.dumps(resultado, ensure_ascii=False, indent=2))
            print('Candidatas apenas: confira a versão final visualmente.', file=sys.stderr)
            return int(any(v['pagina_fisica'] is None for v in resultado.values()))
        erros = pacote(args.caminho) if args.modo == 'pacote' else guia(ler(args.caminho))
    except (OSError, ValueError, RuntimeError, subprocess.SubprocessError) as exc:
        print(f'ERRO: {exc}', file=sys.stderr); return 2
    for erro in erros:
        print(f'FALHA: {erro}')
    if not erros:
        print('OK: verificações estruturais locais passaram; conteúdo e instalação não certificados.')
    return int(bool(erros))


if __name__ == '__main__':
    sys.exit(main())
