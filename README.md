# Projeto de pesquisa — exemplo reprodutível

Este projeto demonstra uma estrutura simples de pesquisa com dados brutos, dados processados, scripts e outputs.

## Estrutura de pastas

-   `data/raw/`: dados brutos
-   `data/processed/`: dados tratados
-   `scripts/`: scripts de limpeza e análise
-   `outputs/`: resultados gerados pelos scripts
-   `paper/`: espaço reservado para o texto do trabalho

## Arquivos principais

-   `data/raw/municipios_exemplo.csv`: base bruta de exemplo
-   `scripts/01_clean.R`: importa os dados, filtra o ano de 2024, cria variáveis e salva a base tratada
-   `scripts/02_analysis.R`: lê a base tratada, gera uma tabela-resumo e um gráfico, salvando os resultados em `outputs/`

## Como reproduzir

### Opção 1: a partir da raiz do projeto

No R ou no RStudio, com o diretório de trabalho apontando para a pasta raiz do projeto, execute:

``` r
source("scripts/01_clean.R")
source("scripts/02_analysis.R")
```

### Opção 2: a partir da pasta `scripts/`

Abra os arquivos em `scripts/` e rode cada script. Eles também funcionam quando o diretório de trabalho está dentro da pasta `scripts/`.

## Saídas esperadas

Depois de rodar os scripts, você deverá encontrar:

-   `data/processed/pib_tratado.csv`

-   `outputs/resumo_faixa_pib.csv`

-   `outputs/grafico_media_pib.png`
