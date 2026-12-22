# Incidencia de Homepage y Glances

## Sintomas

Los widgets de Glances en Homepage no mostraban informacion, aunque la interfaz web de Glances funcionaba.

## Diagnostico

- Comprobacion de la API desde el servidor.
- Pruebas de conectividad desde el contenedor Homepage.
- Revision de las redes Docker.
- Inspeccion de las reglas nftables.

## Causa

El cortafuegos permitia conexiones desde una direccion concreta de la red Docker, pero Homepage utilizaba otra direccion.

## Solucion

Se adapto la regla para permitir el acceso desde la subred Docker correspondiente al puerto de monitorizacion.

Se actualizo la configuracion persistente y se valido su sintaxis antes de aplicar los cambios.

## Resultado

Los widgets recuperaron su funcionamiento.

## Limitaciones

- La persistencia se configuro y valido, pero falta comprobarla mediante un reinicio completo.
- Una recreacion de la red Docker puede cambiar el identificador de su interfaz.
- Permitir una subred completa amplía el acceso respecto a una regla individual.

## Aprendizaje

Una aplicacion puede funcionar correctamente en el host y resultar inaccesible desde un contenedor debido al cortafuegos.