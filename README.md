# tenis-superficies
Caso práctico: unificación y ralentización de las superficies ATP (2006-2026)
# ¿Se juega igual en todas partes?
Unificación y ralentización de las superficies en el tenis ATP (2006-2026).

**Autora:** Elena Corbalán Gómez
Programación y Análisis de Datos Deportivos, Máster en Análisis de Datos Deportivos

## Estado
Propuesta de diseño: todavía no incluye análisis de datos.

## Estructura
- `data/`: datos originales y procesados (no se suben)
- `codigo/`: scripts de R
- `report/`: informe en Quarto y plantilla de Word
- `logs/`: registro de errores

## Cómo generar el informe
Abrir `report/informe.qmd` y pulsar *Render*.

## Fuentes de datos
| Fuente | Uso | Enlace |
|---|---|---|
| TennisMyLife | Partidos ATP (uso no comercial) | https://github.com/Tennismylife/TML-Database |
| Copia de datos de Jeff Sackmann (CC BY-NC-SA 4.0) | Contraste | https://github.com/Aneeshers/tennis-sackmann-archive |
| Tennis Abstract | Velocidad de referencia | https://tennisabstract.com/reports/atp_surface_speed.html |

Para obtener los datos: ejecutar `codigo/01_importar.R`.