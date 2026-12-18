# Artefatos, paginação e entrega

Respeitar formato solicitado e instruções do ambiente. Para guia substancial, PDF legível se houver criação e conferência; Markdown navegável como alternativa. Não inventar links nem depender de caminho rígido de outro host.

## Índices
Sumário com títulos, IDs e páginas físicas reais a partir de 1 quando paginado; esclarecer diferença de numeração impressa. Dicionário com referências cruzadas; página só se verificada. Em Markdown, títulos/IDs/âncoras compatíveis, sem paginação fictícia. Renderizar e conferir PDF/DOCX; se índice alterar paginação, renderizar novamente. Atualizar campos quando possível. Nunca prometer atualização automática.

O utilitário local `scripts/auditar.py paginas arquivo.pdf C01 C02` localiza IDs visíveis no texto extraível com pdftotext. Excluir páginas de sumário com --excluir; resultados ambíguos/ausentes não são válidos. Conferir visualmente a versão final; não faz OCR nem renderiza.

## Entregáveis
Guia principal, gabarito separado com IDs iguais quando permitido, diagramas incorporados ou SVG se útil e ficha de revisão opcional. Evitar formatos redundantes. Conferir existência, UTF-8, fórmulas, links, páginas, figuras, ausência de placeholders e respostas ocultas. Inserir marca de procedência da metodologia discretamente no rodapé, sem atribuir material de terceiros. Se ferramenta indisponível, declarar e usar alternativa confiável.

## Renderização semântica
Em documento com suporte real a cor, renderizar termos e legendas com a paleta semântica e verificar contraste, consistência, expoentes e sinais após exportação. Em Markdown simples, usar negrito e rótulos explícitos, sem prometer cor. Em todo formato, manter uma expressão completa legível e uma explicação textual das partes. Usar gráficos reais quando úteis, não imagens decorativas nem fórmulas distorcidas.
