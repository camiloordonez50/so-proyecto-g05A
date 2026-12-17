# Proyecto Sprint 2 - YD05-V86Y
**Entorno:** Cliente Zorin OS — Servidor Fedora Server (`192.168.56.101`)

---

## Descripción General
Documentación técnica y evidencias de ejecución correspondientes al **Sprint 2** del proyecto **YD05-V86Y**, abarcando la administración remota mediante SSH, automatización gráfica con Zenity, monitoreo de recursos y procesos, y el despliegue contenerizado con Docker sobre Fedora Server.


*Enlace del video:* https://youtu.be/kyLseEwMzXs
---

## Arquitectura del Entorno

| Rol | Sistema Operativo | Dirección IP / Acceso | Función Principal |
| :--- | :--- | :--- | :--- |
| **Cliente** | Zorin OS | Red Host-Only VirtualBox | Administración SSH, interfaz Zenity y validación web |
| **Servidor** | Fedora Server | `192.168.56.101` | Alojamiento de servicios, diagnóstico y motor Docker |

---

## Puntos Desarrollados (1 – 8)

### 1. Conectividad y Administración Remota (SSH)
* Configuración de red interna entre Zorin OS y Fedora Server.
* Conexión remota segura desde terminal:
  ```bash
  ssh camilo@192.168.56.101
  ```

### 2. Interfaz Gráfica Administrativa (Zenity)
* Implementación de menús interactivos y cuadros de diálogo en Zorin OS mediante `zenity` para facilitar la ejecución de tareas y consultas administrativas.

### 3. Diagnóstico y Monitoreo del Sistema
* Verificación de uso de recursos, almacenamiento, memoria y estado de servicios críticos en Fedora Server:
  ```bash
  df -h
  free -h
  top
  systemctl status sshd
  ```

### 4. Gestión de Procesos
* Inspección y control de procesos activos en tiempo real mediante `ps aux`, `pgrep` y señales de administración de procesos.

### 5. Despliegue de Contenedores con Docker (Punto 8)
* **Instalación y habilitación del servicio:** Instalación de `moby-engine` en Fedora Server y sincronización NTP (`timedatectl set-ntp true`) para validación de certificados TLS.
* **Autenticación en Docker Hub:** Inicio de sesión con la cuenta `juanca070`.
* **Construcción de imagen personalizada (`Dockerfile`):**
  ```dockerfile
  FROM nginx:alpine
  COPY index.html /usr/share/nginx/html/index.html
  EXPOSE 80
  ```
* **Comandos de construcción, publicación y despliegue:**
  ```bash
  docker build -t juanca070/web-grupo5a:v1 .
  docker push juanca070/web-grupo5a:v1
  docker run -d --name contenedor-g05a --restart always -p 8080:80 juanca070/web-grupo5a:v1
  ```
* **Configuración de Firewall:**
  ```bash
  sudo firewall-cmd --add-port=8080/tcp --permanent
  sudo firewall-cmd --reload
  ```

---

## Estructura del Repositorio

```text
repositorio/
├── README.md
└── docker-g05a/
    ├── Dockerfile
    └── index.html
```

---

## Verificación del Servicio
* **Repositorio Docker Hub:** `juanca070/web-grupo5a:v1`
* **Endpoint Local (Fedora):** `http://localhost:8080`
* **Endpoint Remoto (Zorin OS):** `http://192.168.56.101:8080`

---

*Grupo:* 05A  
*Miembro:* Yur Brainer Montenegro Villada - 2560738-2724  
*Miembro:* Juan Camilo Ordoñez Castro - 2560864-2724
*Proyecto:* Sprint 2 – Sitio
*Distribuciones:* Zorin OS 17.3 Core y Fedora Server 44  
