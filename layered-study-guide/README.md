# Layered Study Guide

**© 2026 Caio Moreno — [@morenocaio](https://github.com/morenocaio)**  
Edição pública 2.1.0 · português brasileiro · 17 de dezembro de 2026

> Qualidade antes da quantidade. É preferível ensinar corretamente um conceito a apresentar uma matéria inteira superficialmente.

Projeto original de Caio Moreno, com revisão metodológica e técnica assistida por ChatGPT. Um plugin de instruções para transformar matérias, anotações e documentos em aprendizagem verificável, não em resumos automáticos sem contexto.

![Identidade visual](assets/identidade.svg)

## O que o plugin faz

- Diagnóstico inicial e rota por pré-requisitos, sem presumir conhecimento.
- Três camadas equivalentes: intuitiva, técnica controlada e formal.
- LTC-BR: linguagem técnica controlada em português brasileiro, inspirada em princípios de clareza do ASD-STE100, sem alegar tradução oficial ou certificação.
- CORT: compreender, operar, recuperar e transferir; recuperação ativa, revisão espaçada, exemplos trabalhados, retirada gradual de suporte e critérios de domínio.
- Dicionário semântico e simbólico, mapas mentais relacionais e fluxogramas de decisão.
- Síntese por conceito, exercícios proporcionais ao objetivo e gabarito separado.
- Sumário navegável e páginas físicas apenas quando renderizadas e verificadas.
- Portões de qualidade: produzir, recortar ou bloquear quando as fontes, pré-requisitos ou capacidades não sustentarem um guia confiável.

## Novidade 2.1 — Compreensão Semântica

Simplificação de linguagem sem perda de lógica. A ponte obrigatória conecta contexto, estrutura, leitura, mecanismo, exemplo resolvido, contraste e generalização. Hierarquia visual: conceitos e papéis destacados, cores consistentes com legendas e alternativa textual. Não presumir domínio nem substituir explicação por resumo. A auditoria rejeita saltos lógicos, abreviações obscuras e gráficos contraditórios.

[Exemplo completo: função quadrática](skills/layered-study-guide/examples/guia-quadratica.md)

![Partes de uma função quadrática](skills/layered-study-guide/examples/quadratica-estrutura.svg)

## Fluxo

```mermaid
flowchart TD
 A[Matéria ou fonte] --> B{Evidência suficiente?}
 B -->|Não| C[Explicar impedimento]
 B -->|Parcial| D[Recortar núcleo confiável]
 B -->|Sim| E[Diagnóstico e rota]
 D --> E
 E --> F[Intuição, técnica e formalização]
 F --> G[Aplicação e recuperação]
 G --> H[Mapa, fluxo e síntese]
 H --> I{Auditoria de qualidade}
 I -->|Falha| J[Corrigir ou reduzir escopo]
 J --> I
 I -->|Aprovado| K[Entregar e indicar revisão]
```

## Instalação

1. Baixe o repositório ou clone com `git clone https://github.com/morenocaio/Plugins.git`.
2. Use somente a pasta `layered-study-guide` como raiz do plugin. Para importar um ZIP, compacte o **conteúdo dessa pasta**, incluindo `.codex-plugin`, sem criar um nível de pasta extra.
3. Importe/selecione no host compatível com skills e plugins. Consulte [documentação do empacotamento](https://developers.openai.com/plugins/build/plugins). A aceitação depende do host e da disponibilidade do recurso.
4. Envie apenas o assunto ou arquivo. Exemplos: “Produtos notáveis”, “Introdução à termodinâmica”, “Estude este PDF sem revelar o gabarito”.
5. Opcional: indique modo conceito, capítulo, trilha, problema com pistas, revisão, fonte; formato PDF/Markdown; ou restrição a fontes fornecidas.

Não há serviço próprio, conta externa obrigatória, chave de API, telemetria nem agendamento embutido. O plugin não garante seleção automática ou memória permanente. O modelo e as ferramentas do host executam as instruções e podem produzir erros.

## Estrutura

| Caminho | Função |
|---|---|
| `plugin.json`, `.codex-plugin/plugin.json` | Manifestos e identidade |
| `skills/layered-study-guide/SKILL.md` | Motor de instruções |
| `skills/layered-study-guide/references/` | Método, LTC-BR, qualidade, semântica, perfil, fontes, disciplinas, template e entrega |
| `skills/layered-study-guide/examples/` | Guias de raiz quadrada e função quadrática, diagramas SVG, gabarito e casos de aceitação |
| `skills/layered-study-guide/scripts/auditar.py` | Auditoria estrutural e localização de páginas |
| `skills/layered-study-guide/tests/` | Testes locais |
| [SECURITY.md](SECURITY.md), [PRIVACY.md](PRIVACY.md) | Segurança e proteção de dados |
| [NOTICE.md](NOTICE.md), [CITATION.cff](CITATION.cff) | Autoria e atribuição |
| [CHANGELOG.md](CHANGELOG.md), [VALIDACAO.md](VALIDACAO.md) | Histórico e limites |

## Testes

Python 3.9+; sem dependências Python obrigatórias. A função de paginação requer pdftotext opcionalmente.

```sh
python skills/layered-study-guide/scripts/auditar.py pacote .
python skills/layered-study-guide/scripts/auditar.py guia skills/layered-study-guide/examples/guia-raiz.md
python -m unittest discover -s skills/layered-study-guide/tests -v
```

Os testes estruturais não certificam instalação, desempenho pedagógico, segurança absoluta nem veracidade de futuras respostas. Leia o relatório de validação.

## Direitos e privacidade

Criador do projeto original: Caio Moreno. Revisão assistida por IA; não há reivindicação de autoria de normas, conceitos científicos ou obras de terceiros. A marca de procedência dos guias identifica o método, não transfere a autoria dos materiais estudados ao criador. Não há licença aberta concedida por este README; veja [NOTICE](NOTICE.md). O histórico Git auxilia a documentar versões, mas não equivale a registro oficial de propriedade intelectual nem assinatura digital.

Não compartilhe documentos confidenciais sem verificar o tratamento de dados pelo host. Veja [PRIVACY](PRIVACY.md) e [SECURITY](SECURITY.md).
