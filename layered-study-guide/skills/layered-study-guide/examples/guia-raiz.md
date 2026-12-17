# Raiz quadrada principal: por que √(a²) = |a|?

Fundamentos de álgebra. Escopo: números reais.

## 01 — Sumário
02 Rota · 03 Dicionário · 04 C01 Raiz principal · 05 Mapa mental · 06 Fluxograma · 07 Prática · 08 Revisão · 09 Síntese · 10 Fontes. Markdown sem páginas fixas.

## 02 — Rota
K01: distinguir raiz principal de soluções de equação. K02: simplificar √(a²) preservando sinais. Pré-requisitos: quadrado, ordem, zero. D01: calcule (−4)² e explique o sinal sem consultar.

## 03 — Dicionário
| Termo | Significado | Em palavras simples | Exemplo |
|---|---|---|---|
| Quadrado | a·a | Multiplicar por si | (−2)² = 4 |
| Módulo | Distância a zero | Tamanho sem sinal | \|−2\| = 2 |
| Raiz principal | Único real não negativo cujo quadrado é o radicando não negativo | Número não negativo que, ao quadrado, dá o número de dentro | √4 = 2 |
| Solução | Valor que satisfaz igualdade | Entrada que faz igualdade funcionar | −2 e 2 satisfazem x² = 4 |

| Símbolo | Nome | Significado | Leitura | Exemplo |
|---|---|---|---|---|
| **a²** | Quadrado | a·a | a vezes a | 3² = 9 |
| **√** | Radical | Raiz principal | Raiz não negativa | √9 = 3 |
| **\|a\|** | Módulo | Distância a zero | Módulo de a | \|−3\| = 3 |
| **≥** | Ordem | Maior ou igual | Pelo menos | 3 ≥ 0 |

## 04 — C01 Raiz principal e módulo

**Intuitiva:** na reta real, −3 e 3 estão à mesma distância de zero. Seus quadrados são iguais a 9. √ escolhe o número não negativo, não ambos. A analogia é sobre distância a zero, não qualquer operação inversa.

```text
−3       0       3
 ●───────●───────●
   3 un.   3 un.
```

**Técnica controlada:** para a real, a² é não negativo. Sua raiz principal também. Se a ≥ 0, √(a²) = a. Se a < 0, √(a²) = −a. Os dois casos são √(a²) = |a|.

**Formal:** para todo a ∈ ℝ, |a| ≥ 0 e |a|² = a². Pela unicidade da raiz quadrada não negativa de a², √(a²) = |a|. Para b ≥ 0, x² = b tem soluções x = ±√b, coincidentes se b = 0. Para b < 0, não há solução real.

Exemplo: (−5)² = 25; √25 = 5 pela definição. Verifique 5 ≥ 0 e 5² = 25. Não escreva √9 = ±3: a expressão √9 vale 3; a equação x² = 9 pede todas as soluções.

**Síntese do conceito:** o quadrado perde sinal; a raiz principal é não negativa; módulo mede distância a zero.

**Recordação ativa — R01:** explique por que √(a²) não pode ser sempre a.

## 05 — Mapa mental
```mermaid
flowchart TD
 A[Raiz principal] -->|retorna| B[Não negativo]
 A -->|aplicada ao quadrado| C[Módulo]
 D[Quadrado] -->|perde| E[Sinal original]
 C -->|mede| F[Distância a zero]
 A -->|diferenciar de| G[Soluções da equação]
```
Raiz principal de quadrado real retorna módulo; quadrado perde sinal, módulo mede distância; resolver equação difere de calcular radical.

## 06 — Fluxograma
```mermaid
flowchart TD
 A["√(a²), a real"] --> B{Sinal conhecido?}
 B -->|Não| C["Manter |a|"]
 B -->|Sim| D{"a ≥ 0?"}
 D -->|Sim| E[a]
 D -->|Não| F[−a]
 C --> G{Resultado não negativo e quadrado correto?}
 E --> G
 F --> G
 G -->|Sim| H[Fim]
 G -->|Não| A
```
Se o sinal não for conhecido, mantenha módulo. Caso contrário, a se a ≥ 0, −a se a < 0. Verifique sinal e quadrado.

## 07 — Prática
- E01: simplifique √((−7)²) e √(0²); justifique.
- E02: compare √16 e as soluções reais de x² = 16.
- E03: simplifique √((x−2)²), x real. Quando o resultado é x−2?

## 08 — Revisão
K01 e K02 não avaliadas. Nível 3: explicar expressão/equação e resolver autonomamente com condições. Nível 4: transferir e demonstrar retenção posterior. Recupere a regra ao fim da sessão, amanhã e alguns dias depois. Se confundir sinais, volte à reta e tente novo exemplo.

## 09 — Síntese
√(a²) = |a| para a real; √b ≥ 0 para b real não negativo; x² = b tem soluções ±√b para b ≥ 0, uma solução se b = 0.

## 10 — Fontes e qualidade
Definições elementares e demonstração por unicidade. Escopo real. Não há avaliação do estudante nem certificação de renderização. Gabarito em separado.

*Metodologia Layered Study Guide · Caio Moreno (@morenocaio) · v2.0.1.*
