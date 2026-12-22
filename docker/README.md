# Infraestructura Docker

| Servicio | Funcion |
| --- | --- |
| Portainer | Administracion de contenedores |
| Homepage | Panel centralizado |
| Jellyfin | Servidor multimedia |
| AdGuard Home | Resolucion y filtrado DNS |
| Uptime Kuma | Monitorizacion de disponibilidad |
| Glances | Monitorizacion de recursos |
| File Browser | Gestion de archivos |
| PairDrop | Transferencia de archivos |

## Decisiones tecnicas

- Uso de contenedores para separar aplicaciones.
- Persistencia de configuraciones mediante volumenes.
- Redes Docker para la comunicacion entre servicios.
- Evitar direcciones IP estaticas innecesarias.
- Acceso a los servicios segun sus necesidades.

## Diagnostico

```bash
docker ps
docker stats --no-stream
docker network ls
docker system df
```

No se publican variables de entorno, credenciales ni configuraciones privadas de produccion.