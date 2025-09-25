# Análise Comparativa de Dados com Subplots em MATLAB

Este repositório demonstra um método fundamental de visualização de dados em MATLAB para realizar análises comparativas. A abordagem utiliza subplots (ou *faceting*) para exibir múltiplos gráficos lado a lado em uma única figura.

> **Nota:** Este projeto representa uma abordagem inicial de análise. Uma versão aprimorada, que utiliza um gráfico de barras agrupado para uma comparação mais direta.

## Descrição da Técnica

O fluxo de trabalho neste projeto inclui:

1.  **Ingestão de Dados:** Carregamento de dados a partir de um arquivo `.xlsx` utilizando a função `readtable`.
2.  **Pré-processamento:** Extração de cada variável de interesse em vetores separados para a plotagem individual.
3.  **Visualização Comparativa com Subplots:**
    *   Uso da função `tiledlayout` para criar uma grade de visualização (neste caso, 1 linha e 3 colunas).
    *   Criação de **gráficos de barras** (*bar charts*) individuais para cada conjunto de dados (ex: Dianteiro, Meio, Traseiro) em seu próprio subplot.
    *   Aplicação de uma **escala logarítmica** (*log scale*) no eixo Y de cada gráfico para visualizar de forma eficaz dados com uma ampla faixa de valores.
    *   **Normalização dos eixos** (*axis normalization*), garantindo que todos os subplots compartilhem os mesmos limites e marcações no eixo Y para permitir uma comparação visual justa e precisa.

## Resultado

O script gera uma figura única contendo três gráficos distintos, permitindo uma comparação clara e organizada entre os diferentes cenários.

## Como Usar

Este script foi projetado como um template. Para usá-lo com seus próprios dados, siga as instruções nos comentários do arquivo `matlab_comparative_analysis_subplots.m`.
