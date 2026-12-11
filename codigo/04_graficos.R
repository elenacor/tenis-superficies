library(readr)
library(dplyr)
library(ggplot2)

velocidad <- read_csv("data/processed/velocidad.csv", show_col_types = FALSE)

colores <- c(Clay = "#C8642B", Grass = "#3F7D20", Hard = "#2B6CA3")

g1 <- velocidad |>
  group_by(anio, surface) |>
  summarise(pct_aces = weighted.mean(pct_aces, puntos), .groups = "drop") |>
  ggplot(aes(anio, pct_aces, colour = surface)) +
  geom_line(linewidth = 1) +
  scale_colour_manual(values = colores) +
  labs(title = "¿Se acercan las superficies?",
       x = NULL, y = "% de saques directos", colour = "Superficie") +
  theme_minimal(base_family = "serif")

dir.create("report/figuras", showWarnings = FALSE)
ggsave("report/figuras/convergencia.png", g1, width = 8, height = 4.5, dpi = 300)