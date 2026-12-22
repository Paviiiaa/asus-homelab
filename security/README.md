# Seguridad

## Medidas implementadas

- Acceso remoto mediante Tailscale.
- Cortafuegos basado en nftables.
- Restriccion del acceso a servicios.
- HTTPS para servicios publicados mediante Tailscale Serve.
- Separacion de aplicaciones mediante Docker.
- Copias de seguridad de configuraciones relevantes.

## Principios

- Minimo privilegio.
- Reduccion de la superficie de exposicion.
- Validacion de cambios antes de aplicarlos.
- Recuperacion ante errores de configuracion.

## Privacidad del repositorio

No se incluyen:

- Credenciales o tokens.
- Direcciones IP reales.
- Nombres privados de dispositivos.
- Identificadores de redes Docker.
- Reglas completas del cortafuegos de produccion.
- Copias de seguridad con informacion personal.

Este proyecto no constituye una auditoria de seguridad.