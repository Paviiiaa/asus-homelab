# Resiliencia del servicio DNS

## Problema

La dependencia de un servidor DNS domestico puede provocar problemas de navegacion cuando el servidor deja de responder.

## Solucion

- AdGuard Home como resolvedor privado.
- Resolvedor publico adicional.
- MagicDNS habilitado.
- Recuperacion automatica del contenedor mediante systemd.

## Pruebas realizadas

1. Detencion temporal de AdGuard Home.
2. Comprobacion de navegacion desde un cliente remoto.
3. Simulacion de perdida silenciosa de paquetes DNS.
4. Verificacion de conectividad mediante datos moviles.
5. Restauracion del servicio y retirada de reglas temporales.

## Resultado

La navegacion desde el dispositivo probado continuo funcionando durante la simulacion de perdida de paquetes DNS.

## Limitaciones

La prueba de apagado fisico completo del servidor sigue pendiente.

La disponibilidad del resolvedor alternativo no implica que exista filtrado personalizado permanente.