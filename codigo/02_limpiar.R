library(readr)
library(dplyr)
library(stringr)
library(lubridate)
library(logger)

dir.create("logs", showWarnings = FALSE)
log_appender(appender_tee("logs/limpiar.log"))

partidos <- read_csv("data/processed/partidos.csv", show_col_types = FALSE)
log_info("Partidos al empezar: {nrow(partidos)}")

# Antes de filtrar, mira qué códigos de nivel existen:
# count(partidos, tourney_level)

limpios <- partidos |>
  mutate(anio = year(ymd(tourney_date))) |>
  # 1. Duplicados al unir fuentes
  distinct(tourney_id, match_num, .keep_all = TRUE) |>
  # 2. Competiciones por equipos
  filter(!str_detect(tourney_name, "Davis Cup|United Cup|Laver Cup")) |>
  # 3. Solo tierra, hierba y pista dura (excluye moqueta)
  filter(surface %in% c("Clay", "Grass", "Hard")) |>
  # 4. Retiradas, walkovers y partidos sin estadísticas de saque
  filter(!str_detect(score, "RET|W/O|DEF"),
         !is.na(w_svpt), !is.na(l_svpt), w_svpt > 0, l_svpt > 0)

log_info("Partidos tras la limpieza: {nrow(limpios)}")

# Comprobación: ningún porcentaje fuera de 0-1
stopifnot(all(limpios$w_ace <= limpios$w_svpt))

write_csv(limpios, "data/processed/partidos_limpios.csv")