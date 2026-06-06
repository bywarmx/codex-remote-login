#!/bin/bash

# Script para establecer el túnel SSH de Codex de forma interactiva.

# Pedir usuario
read -p "Introduce el usuario del servidor remoto (ej. bywarrior): " SSH_USER
if [ -z "$SSH_USER" ]; then
    echo "Error: El usuario no puede estar vacío."
    exit 1
fi

# Pedir IP o dominio
read -p "Introduce la IP o dominio del servidor remoto (ej. lobosolitario.tk): " SSH_HOST
if [ -z "$SSH_HOST" ]; then
    echo "Error: La IP o dominio no puede estar vacío."
    exit 1
fi

echo ""
echo "================================================================"
echo "Estableciendo túnel para redireccionar el puerto 1455..."
echo "Comando a ejecutar: ssh -L 1455:localhost:1455 ${SSH_USER}@${SSH_HOST}"
echo "================================================================"
echo "Una vez iniciada la sesión:"
echo "1. Ejecuta el comando de login en Codex en el servidor remoto."
echo "2. Abre el enlace de login en el navegador de tu máquina local."
echo "3. Tras completar el login, la redirección a localhost:1455 funcionará."
echo "4. Puedes cerrar la conexión SSH cuando hayas terminado."
echo "================================================================"
echo ""

# Ejecutar el comando SSH
ssh -L 1455:localhost:1455 "${SSH_USER}@${SSH_HOST}"
