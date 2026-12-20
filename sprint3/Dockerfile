# Imagen base asignada al grupo 5
FROM ubuntu:24.04

# Evita preguntas interactivas al instlar paquetes
ENV DEBIAN_FRONTEND=noninteractive

# Herramientas pedidas: git, curl, un editor(nano) y un compilador(build-essential trae gcc y make
RUN apt-get update && apt-get install -y --no-install-recommends \
git curl nano build-essential \
&& rm -rf /var/lib/apt/lists/*

# Usuario sin permisos de administrador (con carpeta home y bash) 
RUN useradd -m -s /bin/bash estudiante 

# Desde aqui todo corre como ese usuario
USER estudiante
WORKDIR /home/estudiante

# Al iniciar el contenedor abre una terminal bash
CMD ["bash"]
