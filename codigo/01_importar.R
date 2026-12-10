library(readr)
library(dplyr)
library(logger)

dir.create("logs", showWarnings = FALSE)
dir.create("data/raw", recursive = TRUE, showWarnings = FALSE)
log_appender(appender_tee("logs/importar.log"))

base <- "https://raw.githubusercontent.com/Tennismylife/TML-Database/HEAD/"

descargar <- function(anio) {
  destino <- file.path("data/raw", paste0(anio, ".csv"))
  if (file.exists(destino)) return(destino)
  tryCatch({
    download.file(paste0(base, anio, ".csv"), destino, mode = "wb")
    log_info("Descargado {anio}")
    destino
  }, error = function(e) {
    log_error("Fallo en {anio}: {conditionMessage(e)}")
    NULL
  })
}

archivos <- unlist(lapply(2006:2025, descargar))

partidos <- lapply(archivos, read_csv,
                   col_types = cols(.default = col_character())) |>
  bind_rows() |>
  type_convert()

write_csv(partidos, "data/processed/partidos.csv")