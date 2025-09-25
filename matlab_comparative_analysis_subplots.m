clear all; close all; clc

%% Importar o gráfico
T = readtable('XXXXXX.xlsx', 'VariableNamingRule', 'preserve');

%{
[GUIA]
('XXXXXX.xlsx') -> Substitua pelo nome do arquivo que contém os dados.
('VariableNamingRule', 'preserve') -> Preserva os nomes das variáveis como estão no arquivo, útil para manter a consistência dos nomes das colunas.
%}

%% Monta matriz de dados: cada linha é uma condição, cada coluna é uma variável
dados_a = T.VARIAVEL_1;
dados_b = T.VARIAVEL_2; 
dados_c = T.VARIAVEL_3;

%{
[GUIA]
('dados_a', 'dados_b', 'dados_c') -> Substitua pelos nomes das variáveis que você deseja plotar. 
('T.VARIAVEL_1', 'T.VARIAVEL_2', 'T.VARIAVEL_3') -> Substitua pelos nomes das colunas do arquivo Excel que contêm os dados.
%}

%% Cria gráfico agrupado
figure
tiledlayout (1, 3) % 1 linha, 3 colunas

% Igualando a ovalor em Y
%valor_max = max([max(dados_a), max(dados_b), max(dados_c)]);

% definir os valores do eixo Y
valores_y = [...
    0.0004, 0.0005, ...
    0.001, 0.0012, 0.0015, 0.0018, 0.002, 0.0025, ...
    0.005, 0.01, 0.05, 0.1, ...
    0.5, 1, 2, 3.5];

%{
[GUIA]
('valores_y') -> Define os valores específicos para o eixo Y, garantindo que todos os gráficos tenham a mesma escala.
('0.0004, 0.0005, ...') -> Substitua pelos valores que você deseja usar no eixo Y. 
                           Esses valores devem ser escolhidos com base nos dados que você está plotando.
%}    


nexttile
bar(dados_a, 'grouped', 'FaceColor', 'b');
title('TITULO DO GRÁFICO A');
legend({'TITULO DA LEGENDA'}, 'Location', 'northwest');
% Valor maximo no eixo Y
%ylim([0 valor_max]);
% Definir rótulos no eixo X
xticks(1:height(T));
xticklabels(T.Condicao);
% Aplicar valores Y
yticks(valores_y);
ylim([min(valores_y) max(valores_y)]); % Garante que o eixo Y esteja de acordo com os valores definidos
%Eixos 
xlabel('Condição');
ylabel('Dano');
% Y em escala logaritmica
set(gca, 'YScale', 'log');

nexttile
bar(dados_b, 'grouped', 'FaceColor', 'g');
title('TITULO DO GRÁFICO B');
legend({'A3x Meio'}, 'Location', 'northwest');
% Valor maximo no eixo Y
%ylim([0 valor_max]);
% Definir rótulos no eixo X
xticks(1:height(T));
xticklabels(T.Condicao);
% Aplicar valores Y
yticks(valores_y);
ylim([min(valores_y) max(valores_y)]); % Garante que o eixo Y esteja de acordo com os valores definidos
%Eixos 
xlabel('Condição');
ylabel('Dano');
% Y em escala logaritmica
set(gca, 'YScale', 'log');

nexttile
bar(dados_c, 'grouped', 'FaceColor', 'r');
title('TITULO DO GRÁFICO C');
legend({'A4x Traseiro'}, 'Location', 'northwest');
% Valor maximo no eixo Y
%ylim([0 valor_max]);
% Definir rótulos no eixo X
xticks(1:height(T));
xticklabels(T.Condicao);
% Aplicar valores Y
yticks(valores_y);
ylim([min(valores_y) max(valores_y)]); % Garante que o eixo Y esteja de acordo com os valores definidos
%Eixos 
xlabel('Condição');
ylabel('Dano');
% Y em escala logaritmica
set(gca, 'YScale', 'log');

%{
[OBSERVAÇÃO]
    (VALOR MÁXIMO NO EIXO Y) -> Não compensa, depende do tamanho dos dados.
    (TILED LAYOUT) -> Permite criar gráficos lado a lado, facilitando a comparação visual.
    (TITULOS INDIVIDUAIS) -> Cada gráfico tem seu título, facilitando a identificação.
    (LEGENDAS INDIVIDUAIS) -> Cada gráfico tem sua legenda, facilitando a identificação.
    (XTICKS E XLABELS) -> Mantém os rótulos do eixo X consistentes em todos os gráficos.
    ('GROUPED') -> Mantém o estilo de gráfico agrupado (clusterizado).
    (Y SCALE LOG) -> Mantém a escala logarítmica no eixo Y, útil para dados com grande variação.
    (VALORES Y) -> Define valores específicos para o eixo Y, garantindo consistência entre os gráficos.
    (YTICKS E YLIM) -> Define os ticks e limites do eixo Y, garantindo que todos os gráficos tenham a mesma escala.
%}



