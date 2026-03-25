# 01_clean.R
# Importa os dados brutos, faz transformações simples e salva em data/processed/

get_project_root <- function() {
  wd <- getwd()
  if (basename(wd) == "scripts") {
    return(normalizePath("..", winslash = "/", mustWork = TRUE))
  }
  return(normalizePath(".", winslash = "/", mustWork = TRUE))
}

project_root <- get_project_root()
input_file <- file.path(project_root, "data", "raw", "municipios_exemplo.csv")
output_file <- file.path(project_root, "data", "processed", "pib_tratado.csv")

dados <- read.csv(input_file, stringsAsFactors = FALSE)

# Transformações simples:
# 1) filtrar apenas o ano de 2024
# 2) criar PIB per capita em milhares
# 3) criar uma faixa simples de PIB per capita

dados_2024 <- subset(dados, ano == 2024)
dados_2024$pib_mil <- dados_2024$pib_per_capita / 1000
dados_2024$faixa_pib <- ifelse(dados_2024$pib_per_capita >= 55000, "alto", "medio/baixo")

write.csv(dados_2024, output_file, row.names = FALSE)

cat("Arquivo salvo em:", output_file, "\n")
