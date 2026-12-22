# Monitorizacion

## Herramientas

| Herramienta | Funcion |
| --- | --- |
| Homepage | Visualizacion centralizada |
| Glances | CPU, RAM, almacenamiento y recursos |
| Uptime Kuma | Disponibilidad de servicios |
| SMART | Indicadores de salud del disco |

## Optimizacion del sistema

- ZRAM de 2 GiB con compresion LZ4.
- Swap fisica de 3 GiB.
- Prioridad superior para ZRAM.
- Swappiness configurado en 100.
- Limitacion del almacenamiento de journald.
- Mantenimiento TRIM programado.
- Eliminacion de servicios de monitorizacion duplicados.

Estas decisiones se adaptan a un equipo con recursos limitados y no representan una configuracion universal.