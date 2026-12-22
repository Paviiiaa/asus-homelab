
<h1 align="center">🖥️ ASUS Homelab</h1>

<h3 align="center">Self-hosted Infrastructure · Linux · Networking · Automation</h3>

<p align="center">
  <img src="https://img.shields.io/badge/Debian-13-A81D33?style=for-the-badge&logo=debian"/>
  <img src="https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white"/>
  <img src="https://img.shields.io/badge/Tailscale-VPN-242424?style=for-the-badge"/>
  <img src="https://img.shields.io/badge/Operación-24%2F7-2EA44F?style=for-the-badge"/>
</p>

---

## 📖 Descripción del proyecto

ASUS Homelab es un proyecto personal de infraestructura informática doméstica basado en la reutilización de un ordenador portátil como servidor dedicado.

El proyecto nace de mi interés por la administración de sistemas, las redes informáticas, la ciberseguridad y la automatización.

Su objetivo es implementar una infraestructura funcional, eficiente y segura utilizando hardware de recursos limitados.

## 🎯 Objetivos

- Reutilizar hardware existente.
- Centralizar servicios informáticos.
- Administrar sistemas Linux.
- Implementar servicios mediante contenedores.
- Establecer conexiones remotas seguras.
- Automatizar tareas de mantenimiento.
- Mejorar la disponibilidad de los servicios.
- Optimizar el consumo de recursos.
- Adquirir experiencia técnica mediante proyectos reales.

## 💻 Hardware

| Componente | Especificación |
|---|---|
| Equipo | ASUS VivoBook E410MA |
| CPU | Intel Celeron N4020 |
| Núcleos | 2 |
| RAM | 4 GB |
| Almacenamiento interno | eMMC 64 GB |
| Almacenamiento externo | Toshiba 250 GB |
| Sistema de archivos | ext4 |
| Sistema operativo | Debian 13 |
| Funcionamiento | 24/7 |

## 🌐 Arquitectura

```mermaid
flowchart TD
    A[Dispositivos cliente] --> B[Red local]
    A --> C[Tailscale VPN]
    B --> D[nftables]
    C --> D

    subgraph ASUS["ASUS Homelab - Debian 13"]
        D --> E[Docker]
        D --> F[SSH]
        D --> G[Glances]

        E --> H[Jellyfin]
        E --> I[AdGuard Home]
        E --> J[Portainer]
        E --> K[Uptime Kuma]
        E --> L[Homepage]
        E --> M[File Browser]
        E --> N[PairDrop]

        O[systemd] --> P[Recuperación automática]
        P --> I

        H --> Q[Almacenamiento Toshiba]
        M --> Q
    end
```

## 📦 Servicios implementados

| Servicio | Función |
|---|---|
| Docker | Gestión de contenedores |
| Portainer | Administración gráfica de Docker |
| Jellyfin | Servidor multimedia |
| AdGuard Home | Resolución DNS y filtrado |
| Tailscale | Red privada virtual |
| Uptime Kuma | Monitorización de disponibilidad |
| Glances | Monitorización del sistema |
| Homepage | Panel centralizado de servicios |
| File Browser | Administración de archivos |
| PairDrop | Transferencia de archivos |
| OpenSSH | Administración remota |

## 🔐 Seguridad

La infraestructura incorpora diferentes mecanismos de protección y control de acceso:

- Cortafuegos mediante nftables.
- Acceso remoto mediante Tailscale.
- Administración mediante SSH.
- Acceso HTTPS a servicios internos.
- Restricciones de acceso según interfaces de red.
- Control de comunicaciones entre contenedores y anfitrión.
- Filtrado DNS mediante AdGuard Home.

Las configuraciones publicadas en este repositorio serán anonimizadas para proteger la infraestructura real.

## ⚡ Optimización del sistema

Debido a las limitaciones del hardware, se han aplicado diferentes medidas de optimización:

| Tecnología | Configuración |
|---|---|
| ZRAM | 2 GiB |
| Compresión ZRAM | LZ4 |
| Swap convencional | 3 GiB |
| Prioridad ZRAM | 100 |
| Swappiness | 100 |
| Journald | Limitación de almacenamiento |
| TRIM | Mantenimiento periódico |

El objetivo es reducir la presión sobre la memoria física y evitar escrituras innecesarias en el almacenamiento interno.

## 🔄 Disponibilidad y recuperación

Se han implementado mecanismos para mejorar la recuperación de servicios ante incidencias:

- Políticas de reinicio de contenedores.
- Servicios y temporizadores systemd.
- Comprobación periódica del estado de AdGuard Home.
- Recuperación automática del servicio DNS.
- Configuración de un resolvedor DNS alternativo.
- Monitorización mediante Uptime Kuma.
- Copias de seguridad locales y externas.

## 🧪 Pruebas realizadas

### Tolerancia a fallos DNS

Se realizaron pruebas controladas para comprobar el comportamiento de los dispositivos conectados a Tailscale ante una interrupción del servicio DNS principal.

Las pruebas incluyeron:

- Detención temporal de AdGuard Home.
- Simulación de pérdida de comunicación DNS.
- Comprobación de navegación desde una red móvil.
- Recuperación del servicio principal.

Resultado: se mantuvo la navegación durante las pruebas realizadas mediante el resolvedor alternativo.

La prueba de apagado físico completo del servidor queda pendiente de documentar.

### Resolución de conflictos Docker

Se identificó un conflicto de direccionamiento IP entre contenedores tras una interrupción eléctrica.

Solución:

- Eliminación de una asignación IP estática conflictiva.
- Uso de direccionamiento dinámico.
- Revisión de las dependencias entre servicios.
- Verificación de la recuperación de AdGuard Home.

### Comunicación entre Homepage y Glances

Se diagnosticó un problema de comunicación entre un contenedor Docker y un servicio ejecutado en el anfitrión.

La causa fue una regla del cortafuegos asociada a una dirección IP de contenedor que había cambiado.

Se modificó la regla para permitir el acceso desde la subred Docker correspondiente al puerto necesario.

La configuración persistente fue validada. Queda pendiente comprobar su comportamiento tras un reinicio completo.

## 💾 Almacenamiento y copias de seguridad

- Almacenamiento externo mediante disco Toshiba.
- Sistema de archivos ext4.
- Monitorización del estado de los discos mediante SMART.
- Copias de seguridad de configuraciones.
- Conservación de scripts de recuperación.
- Verificación de las copias realizadas.

## 🛠️ Conocimientos aplicados

- Administración de Linux.
- Redes TCP/IP.
- Resolución DNS.
- VPN.
- Contenedores Docker.
- Cortafuegos.
- Automatización mediante Bash.
- Gestión de servicios systemd.
- Monitorización.
- Diagnóstico de incidencias.
- Gestión de almacenamiento.
- Optimización de recursos.

## 🚀 Próximos objetivos

- Ampliar la documentación técnica.
- Publicar ejemplos de configuraciones anonimizadas.
- Documentar scripts de automatización.
- Realizar nuevas pruebas de disponibilidad.
- Implementar un laboratorio de ciberseguridad.
- Investigar alternativas de conectividad de respaldo.
- Continuar optimizando la infraestructura.

## 👨‍💻 Autor

**Adrián Pavía**

Estudiante de Sistemas Microinformáticos y Redes (SMR).

Proyecto personal desarrollado como parte de mi aprendizaje autodidacta en administración de sistemas, redes y ciberseguridad, utilizando documentación técnica y herramientas de inteligencia artificial como apoyo.

GitHub: [Paviiiaa](https://github.com/Paviiiaa)

---

<p align="center">
  <b>Always learning. Always building.</b>
</p>


## Documentación técnica

| Área | Documentación |
| --- | --- |
| Arquitectura | [Hardware y arquitectura](architecture/README.md) |
| Docker | [Infraestructura de contenedores](docker/README.md) |
| Redes | [VPN, DNS y conectividad](networking/README.md) |
| Seguridad | [Medidas de protección](security/README.md) |
| Automatización | [Scripts y systemd](scripts/README.md) |
| Backups | [Copias de seguridad](backups/README.md) |
| Monitorización | [Recursos y disponibilidad](monitoring/README.md) |
| Troubleshooting | [Incidencias reales](troubleshooting/README.md) |
| Capturas | [Evidencias visuales](screenshots/README.md) |


## Vista del servidor

![Panel principal del ASUS Homelab](screenshots/01-homepage-overview.png)

[Ver galeria completa de capturas](screenshots/README.md)
