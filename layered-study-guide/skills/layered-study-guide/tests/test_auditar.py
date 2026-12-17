import sys
import unittest
from pathlib import Path
import tempfile
import shutil
import json

SKILL = Path(__file__).resolve().parents[1]
ROOT = SKILL.parents[1]
sys.path.insert(0, str(SKILL / 'scripts'))
import auditar


class AuditTests(unittest.TestCase):
    def test_package(self):
        self.assertEqual(auditar.pacote(ROOT), [])

    def test_package_wrong_skills_path(self):
        with tempfile.TemporaryDirectory() as tmp:
            dst = Path(tmp) / 'plugin'
            shutil.copytree(ROOT, dst, ignore=shutil.ignore_patterns('__pycache__'))
            p = dst / '.codex-plugin/plugin.json'
            data = json.loads(p.read_text(encoding='utf8'))
            data['skills'] = './skills/layered-study-guide/SKILL.md'
            p.write_text(json.dumps(data), encoding='utf8')
            self.assertTrue(any('diretório' in x for x in auditar.pacote(dst)))

    def test_example(self):
        self.assertEqual(auditar.guia(auditar.ler(SKILL / 'examples/guia-raiz.md')), [])

    def test_missing_section(self):
        self.assertTrue(auditar.guia('# Aula\n## 01 — Sumário'))

    def test_answers_detected(self):
        t = auditar.ler(SKILL / 'examples/guia-raiz.md') + '\n## 11 — Gabarito\n'
        self.assertTrue(any('gabarito' in x for x in auditar.guia(t)))

    def test_page_unique_missing_ambiguous(self):
        r = auditar.localizar(['C01 índice', '04 — C01 título', 'C02 título', 'C02 repetido'], ['C01','C02','C03'], [1])
        self.assertEqual(r['C01']['pagina_fisica'], 2)
        self.assertEqual(r['C02']['estado'], 'ambiguo')
        self.assertEqual(r['C03']['estado'], 'ausente')

    def test_page_exact_id(self):
        r = auditar.localizar(['C010 outro', 'C01: certo'], ['C01'])
        self.assertEqual(r['C01']['pagina_fisica'], 2)

    def test_math_example(self):
        from math import isqrt
        for a in (-7,-5,-3,0,3,5,7):
            self.assertEqual(isqrt(a*a), abs(a))
        for x in (1,2,3):
            self.assertEqual(isqrt((x-2)**2), abs(x-2))

if __name__ == '__main__':
    unittest.main()
