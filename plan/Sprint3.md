# Sprint 3 — Contenedores y Orquestación (Docker y Kubernetes)

* **Grupo:** Grupo 5 (`g05`)
* **Integrantes:** Camilo y Yur
* **Código del sprint:** `YD05-HYRW`
* **Imagen base asignada:** `ubuntu:24.04`
* **Imagen en Docker Hub:** [`juanca070/g05-ubuntu:1.0`](https://hub.docker.com/r/juanca070/g05-ubuntu)

---

## Paso 1: Dockerfile e imagen personalizada

Se creó el archivo `Dockerfile` dentro de `~/so-proyecto-g05A/sprint3` usando **Ubuntu 24.04** como base, instalando las herramientas solicitadas (`git`, `curl`, `nano` y `build-essential` con `gcc` y `make`), creando un usuario sin privilegios (`estudiante`) y configurando `bash` como comando por defecto.

```dockerfile
# Imagen base asignada al grupo 5
FROM ubuntu:24.04

# Evita preguntas interactivas al instalar paquetes
ENV DEBIAN_FRONTEND=noninteractive

# Herramientas pedidas: git, curl, un editor (nano) y un compilador (build-essential trae gcc y make)
RUN apt-get update && apt-get install -y --no-install-recommends \
    git curl nano build-essential \
    && rm -rf /var/lib/apt/lists/*

# Usuario sin permisos de administrador (con carpeta home y bash)
RUN useradd -m -s /bin/bash estudiante

# Desde aquí todo corre como ese usuario
USER estudiante
WORKDIR /home/estudiante

# Al iniciar el contenedor abre una terminal bash
CMD ["bash"]
