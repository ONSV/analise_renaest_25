# Cria arquivos temporarios para baixar o .zip e descompactar

temp1 <- tempfile()
temp2 <- tempfile()

download.file(
  url = "https://dados.transportes.gov.br/dataset/42e2320b-ea67-4fdc-896f-71363e043fc6/resource/da6babad-68a6-461b-89f9-e06fd19ef7e6/download/renaest_dabertos_20260112.zip",
  destfile = temp1,
  method = "wget"
)

unzip(zipfile = temp1, exdir = temp2)

# Carrega apenas o csv das vitimas e salva em um .rda para o uso no projeto

vitimas <- readr::read_csv2(paste0(
  temp2,
  "/Vitimas_DadosAbertos_20260212.csv"
))

save(vitimas, file = "data/vitimas.rda")
