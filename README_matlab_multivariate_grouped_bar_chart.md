# Análise Comparativa Multivariada com Gráficos de Barras Agrupadas

Este repositório demonstra uma abordagem avançada para a visualização de dados comparativos em MATLAB, utilizando um gráfico de barras agrupadas para uma análise mais densa e eficiente.

> **Nota:** Este projeto é a versão aprimorada de uma análise inicial que utiliza subplots.

## Descrição da Técnica

O fluxo de trabalho neste projeto inclui:

1.  **Ingestão e Pré-processamento:** Carregamento e extração de dados de um arquivo `.xlsx`.
2.  **Remodelagem de Dados (*Data Reshaping*):** Combinação de múltiplas variáveis de interesse em uma única matriz para otimizar a plotagem.
3.  **Visualização Avançada:**
    *   Criação de um **gráfico de barras agrupadas** (*Grouped Bar Chart*) que exibe e compara múltiplas variáveis (ex: Dianteiro, Meio, Traseiro) simultaneamente para cada categoria no eixo X (ex: "Condição").
    *   Essa abordagem permite uma **análise multivariada** direta dentro de cada categoria, tornando as comparações mais eficientes.
    *   Uso de **mapeamento de cores categóricas** para diferenciar visualmente cada variável.
    *   Aplicação de uma **escala logarítmica** no eixo Y para garantir a visibilidade de dados com grande amplitude.

## Resultado

O script gera um único gráfico consolidado, ideal para relatórios e apresentações onde a comparação direta entre variáveis é o objetivo principal.

## Como Usar

Este script foi projetado como um template. Para usá-lo com seus próprios dados, siga as instruções nos comentários do arquivo `matlab_multivariate_grouped_bar_chart.m`.
