# Dicionário, mapa mental e fluxograma

## Dicionário semântico
Ordenar termos por dependência, não apenas alfabeto. Para cada termo: nome técnico, definição, linguagem simples, relação com outros conceitos, condições, exemplo e contraste quando útil. Registrar aliases sem confundir significados. Usar IDs de conceito e páginas somente verificadas.

| Símbolo | Nome | Significado matemático | Definição simples | Exemplo |
|---|---|---|---|---|
| **√** | Radical | Raiz quadrada principal, no contexto real | Número não negativo cujo quadrado é o radicando | √9 = 3 |

Ler expressões estruturadas e traduzir para português sem perder condições. Não preencher glossário com termos irrelevantes.

## Mapa mental relacional
Objetivo: relacionar significados. Nó central, conceitos necessários, conectores nomeados (depende de, implica, representa, distingue-se de), hierarquia legível e contraste. Não usar proximidade como substituto de relação. Mapas não são evidência de retenção: pedir reconstrução sem consulta.

## Fluxograma
Objetivo: orientar decisões. Início → decisão → ramos rotulados → ações → verificação → fim ou retorno. Em teoria sem algoritmo, usar classificação, análise de hipótese ou revisão. Verificar caminhos típicos, limites e erros; não aplicar regra quando condição falha. Não forçar um método único se existem alternativas.

## Identidade visual
Papel claro quadriculado discreto, títulos elegantes, caixas pastel amarelo/lilás/verde/rosa, conectores simples escuros, contraste e legibilidade. Cor não é único portador de sentido. Preferir diagramas vetoriais precisos, texto selecionável, e equivalente textual acessível. Verificar fórmulas, orientação de setas, escalas e unidades. Diagramas Mermaid podem ter fallback textual; não afirmar renderização sem conferir. Não usar imagens decorativas para preencher espaço.

## Hierarquia visual obrigatória para conteúdo técnico
- Destacar o nome do conceito central em negrito; destacar termos novos na primeira ocorrência; usar títulos proporcionais. Não colocar todo o texto em negrito nem dar o mesmo peso a tudo.
- Fórmula completa primeiro, com partes anotadas. Distinguir símbolo individual e termo inteiro. Preservar agrupamentos, sinais, índices e expoentes. Em contexto de funções quadráticas: [Q] lilás para ax²/a, [L] verde para bx/b, [C] âmbar para c; entrada e saída em texto neutro com rótulos. Em função afim: [A] coeficiente angular, [I] intercepto/coeficiente linear; não transferir o papel angular a b da quadrática. Em outras disciplinas, definir papéis próprios conforme a expressão.
- Reutilizar a mesma cor e rótulo dentro da sequência, legenda e gráfico. Se uma curva compara uma alteração isolada, indicar a função completa e a referência. Não atribuir simultaneamente significados conflitantes à mesma cor.
- Paleta de referência sobre fundo claro: texto #252525; lilás #68409A; verde #17654B; âmbar #92520B; fundos pastel opcionais. Adaptar contraste ao tema escuro. Usar rótulos, negrito, linhas tracejadas e marcadores além de cor; não depender de percepção cromática. Não prometer suporte a cor que o host não oferece: Markdown usa negrito, códigos [Q]/[L]/[C] e legenda; PDF/HTML/SVG utiliza cor real se renderização suportada. Não inserir HTML não suportado no chat. Texto pesquisável e alternativa textual sempre que possível.
- Toda figura deve responder a uma dúvida: qual parte corresponde a qual objeto, como muda, ou por que funciona. Em gráfico de comparação, mesma escala, eixos e unidades, referência visível, variar um parâmetro por vez e verificar pontos. Visual não substitui explicação causal/lógica. Ver ../examples/quadratica-estrutura.svg e ../examples/quadratica-graficos.svg.
