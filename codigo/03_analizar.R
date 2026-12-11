library(readr)
library(dplyr)
library(broom)

limpios <- read_csv("data/processed/partidos_limpios.csv", show_col_types = FALSE)

# Métricas por torneo, año y superficie
velocidad <- limpios |>
  group_by(anio, surface, tourney_name) |>
  summarise(
    puntos    = sum(w_svpt + l_svpt),
    pct_aces  = sum(w_ace + l_ace) / puntos,
    pct_saque = sum(w_1stWon + w_2ndWon + l_1stWon + l_2ndWon) / puntos,
    .groups   = "drop"
  )

# TODO: índice de velocidad (aces observados / esperados) relativo a cada año
# TODO: distancia anual entre las medias de las tres superficies (convergencia)
# TODO: regresión de cada métrica sobre el año con broom::tidy()
# TODO: diferencia por jugador entre su mejor y su peor superficie

write_csv(velocidad, "data/processed/velocidad.csv")