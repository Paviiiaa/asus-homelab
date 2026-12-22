# Arquitectura del homelab

## Hardware

- ASUS E410MA
- Intel Celeron N4020, 2 nucleos
- 4 GB de RAM
- Almacenamiento eMMC de 64 GB
- Disco Toshiba de 250 GB
- Debian 13

## Arquitectura logica

```mermaid
flowchart TD
    A[Dispositivos cliente] --> B[Red local]
    A --> C[Tailscale VPN]
    B --> D[Servidor Debian]
    C --> D
    D --> E[Docker]
    E --> F[Jellyfin]
    E --> G[AdGuard Home]
    E --> H[Homepage]
    E --> I[Portainer]
    E --> J[Uptime Kuma]
    E --> K[File Browser]
    E --> L[PairDrop]
    E --> M[Glances]
    F --> N[Almacenamiento externo]
    D --> O[Systemd y nftables]
```

## Principios de diseno

- Reutilizacion de hardware de bajo consumo.
- Separacion de servicios mediante contenedores.
- Acceso remoto mediante una red privada.
- Monitorizacion centralizada.
- Recuperacion automatizada de servicios.
- Uso eficiente de memoria y almacenamiento.

El diagrama representa la arquitectura logica, no la configuracion exacta de red.