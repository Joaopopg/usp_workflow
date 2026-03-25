# 02_analysis.R
# Carrega os dados transformados e gera saídas em outputs/

get_project_root <- function() {
  wd <- getwd()
  if (basename(wd) == "scripts") {
    return(normalizePath("..", winslash = "/", mustWork = TRUE))
  }
  return(normalizePath(".", winslash = "/", mustWork = TRUE))
}

project_root <- get_project_root()
input_file <- file.path(project_root, "data", "processed", "pib_tratado.csv")
output_table <- file.path(project_root, "outputs", "resumo_faixa_pib.csv")
output_plot <- file.path(project_root, "outputs", "grafico_media_pib.png")

dados <- read.csv(input_file, stringsAsFactors = FALSE)

# Tabela resumo: quantidade de municípios e média do PIB per capita por faixa
media_por_faixa <- aggregate(pib_per_capita ~ faixa_pib, data = dados, FUN = mean)
contagem_por_faixa <- aggregate(municipio ~ faixa_pib, data = dados, FUN = length)

resumo <- merge(media_por_faixa, contagem_por_faixa, by = "faixa_pib")
names(resumo) <- c("faixa_pib", "media_pib_per_capita", "n_municipios")
write.csv(resumo, output_table, row.names = FALSE)

# Gráfico simples em base R
png(filename = output_plot, width = 900, height = 600)
barplot(
  height = resumo$media_pib_per_capita,
  names.arg = resumo$faixa_pib,
  main = "Média do PIB per capita por faixa",
  ylab = "PIB per capita médio",
  xlab = "Faixa de PIB"
)
dev.off()

cat("Tabela salva em:", output_table, "\n")
cat("Gráfico salvo em:", output_plot, "\n")
