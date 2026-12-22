# Conflicto de direcciones IP en Docker

## Sintomas

AdGuard Home no iniciaba correctamente tras una interrupcion electrica.

## Causa

Conflicto de una direccion IP estatica dentro de una red Docker compartida.

## Diagnostico

- Revision del estado de los contenedores.
- Inspeccion de la red Docker.
- Identificacion de la direccion en conflicto.

## Solucion

Se elimino la asignacion estatica innecesaria y se permitio que Docker gestionara la direccion del contenedor.

Se adapto la monitorizacion DNS para utilizar una direccion estable del servidor.

## Resultado

AdGuard Home recupero su funcionamiento y se verifico la resolucion DNS.

## Aprendizaje

Las direcciones estaticas de contenedores introducen dependencias que deben justificarse y gestionarse cuidadosamente.

Un mecanismo de reinicio automatico no resuelve por si mismo un conflicto de red.