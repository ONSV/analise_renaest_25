# Cria arquivos temporarios para baixar o .zip e descompactar

library(curl)
temp1 <- tempfile()
temp2 <- tempfile()

url <- "https://dados.transportes.gov.br/dataset/42e2320b-ea67-4fdc-896f-71363e043fc6/resource/2d2e06de-e11a-4480-8d5a-2e7b55ed9fca/download/renaest_dabertos_20260212.zip"

try(curl_download(url,
                  destfile = temp1,
                  quiet = FALSE,
                  handle = new_handle(timeout = 3600)))

unzip(zipfile = temp1, exdir = temp2)
list.files(temp2)

# Carrega apenas o csv dos acidentes e salva em um .rda para o uso no projeto

acidentes <- readr::read_csv2(paste0(
  temp2,
  "/Acidentes_DadosAbertos_20260212.csv"
))

save(acidentes, file = "data/acidentes.rda", compress = "bzip2")
