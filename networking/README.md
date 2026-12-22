# Redes y conectividad

El servidor proporciona servicios en la red local y acceso remoto mediante Tailscale.

## Tecnologias

- TCP/IP
- DNS
- VPN basada en WireGuard
- MagicDNS
- Tailscale Serve
- HTTPS
- Redes virtuales Docker

## Acceso remoto

Tailscale permite acceder a los servicios desde dispositivos autorizados sin configurar redirecciones publicas de puertos para este acceso.

## Resiliencia DNS

Se utiliza AdGuard Home junto con un resolvedor publico alternativo para reducir la dependencia de un unico servidor DNS.

La configuracion alternativa mejora la disponibilidad, pero no garantiza que todas las consultas pasen por el filtrado personalizado.

Las direcciones reales y los nombres privados de la red se omiten intencionadamente.