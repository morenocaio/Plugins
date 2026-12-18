# C01 — Entendendo a estrutura da função quadrática

**Nível:** iniciante em funções, com ponte de potenciação. **Escopo:** estrutura e papel dos coeficientes; não inclui resolução de raízes por Bhaskara. Exemplo trabalhado, não gabarito de treino.

## Intuição: de onde vem o quadrado?
Imagine um quadrado cujo lado mede x metros. Sua área é lado × lado, portanto x × x = x². Se o lado passa de 1 para 2 m, a área passa de 1 para 4 m²; se passa de 2 para 3 m, vai de 4 para 9 m². A variação não é constante. A área é um exemplo de relação quadrática com x ≥ 0, não de toda parábola física.

Uma **função** associa cada entrada permitida a exatamente uma saída. Uma **função quadrática real** é uma função polinomial de grau dois. O termo de grau dois precisa existir, isto é, seu coeficiente não pode ser zero.

## Técnica controlada: a sintaxe tem significado
**f(x)** = **ax²** [Q] + **bx** [L] + **c** [C]

Leitura: o valor de f na entrada x é a soma de três contribuições. Primeiro eleve x ao quadrado e multiplique por a; depois multiplique x por b; por fim some a constante c. Os sinais podem ser negativos. x é a variável; a, b e c são números fixos em cada função. f(x) é a saída, não f multiplicado por x.

![Estrutura visual da expressão](quadratica-estrutura.svg)

| Elemento | Nome | Papel e significado |
|---|---|---|
| **x** | Variável independente | Entrada que escolhemos dentro do domínio. |
| **f(x)** | Valor da função | Saída correspondente à entrada. |
| **a** | Coeficiente quadrático [Q] | Multiplica x²; seu sinal define a concavidade; seu módulo controla a escala vertical em torno do vértice. |
| **ax²** | Termo quadrático [Q] | Contribuição proporcional ao quadrado da entrada. |
| **b** | Coeficiente linear [L] | Multiplica x; junto de a determina o eixo x = −b/(2a). Não é a inclinação constante da parábola. |
| **bx** | Termo linear [L] | Contribuição proporcional à entrada. |
| **c** | Termo constante [C] | Valor da função em x = 0, pois os outros termos se anulam. |

## Exemplo trabalhado: f(x) = 2x² + 3x + 1
Identifique os papéis: a = 2, b = 3, c = 1. Para descobrir a saída quando x = 2, substitua TODAS as ocorrências de x pelo número 2:

f(2) = 2·(2)² + 3·(2) + 1 — substituição.

f(2) = 2·4 + 3·2 + 1 — potência antes da multiplicação.

f(2) = 8 + 6 + 1 — multiplicações.

f(2) = 15 — soma. A entrada 2 produz a saída 15.

## Contraste: o que cada parte altera?
Comece com f(x)=x². Mude apenas um coeficiente por vez:

| Função | Mudança | Consequência |
|---|---|---|
| 2x² | a: 1 → 2 | Para o mesmo x, o termo quadrático dobra; parábola mais fechada visualmente se a escala for igual. |
| x² + 2x | b: 0 → 2 | Eixo de simetria passa de x=0 a x=−1; vértice passa de (0,0) a (−1,−1). |
| x² + 3 | c: 0 → 3 | Todo valor de saída aumenta 3; o gráfico se desloca verticalmente. |

![Gráficos comparáveis, mesmos eixos e escala](quadratica-graficos.svg)

Na função afim g(x)=mx+n, m é o coeficiente angular, isto é, a variação constante de y por unidade de x; n é o coeficiente linear (intercepto em y). Na quadrática, b é coeficiente do termo de grau 1, não coeficiente angular constante. A inclinação varia.

## Formalização
Para a,b,c reais e a ≠ 0, f: ℝ → ℝ, f(x)=ax²+bx+c. O gráfico é uma parábola. a>0 implica concavidade para cima; a<0, para baixo. Se a=0, não é quadrática; pode ser afim não constante ou constante. O eixo é x=−b/(2a), pois completar o quadrado dá f(x)=a(x+b/(2a))²+c−b²/(4a). A derivação dessa identidade exige produtos notáveis; se ainda não dominados, deixar a derivação para o capítulo correspondente e ensinar a ponte antes de exigir aplicação.

## Síntese
A função recebe x; o termo quadrático torna o grau igual a dois; cada termo contribui para a saída. Coeficiente é o número que multiplica a parte variável; termo é a parcela completa. c=f(0). a não pode ser zero.

Mapa: função → associa entrada a saída; expressão → soma termos; termo quadrático → define grau; coeficientes → parametrizam gráfico.
Fluxo: identificar maior expoente com coeficiente não nulo → é 2? sim: quadrática; não: classificar pelo grau e verificar se a expressão é polinomial.
Prática sem resposta: em h(x)=−x²+4x−2, identifique termos e coeficientes, determine h(1) e explique o sinal de a. Compare h com h(x)+3. Reconstrua a leitura da fórmula sem consultar.

Metodologia Layered Study Guide · Caio Moreno (@morenocaio) · v2.1.0.
