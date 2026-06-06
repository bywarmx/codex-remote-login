#!/bin/bash

# Script para completar el inicio de sesión remoto de Codex enviando
# la URL de callback de localhost directamente al puerto local del servidor.

# Verificar si se pasó el argumento con la URL
if [ -z "$1" ]; then
    echo "Error: Debes proporcionar la URL de redirección que falló en tu navegador."
    echo ""
    echo "Uso:"
    echo "  $0 \"<URL_DE_LOCALHOST>\""
    echo ""
    echo "Ejemplo:"
    echo "  $0 \"http://localhost:1455/auth/callback?code=ac_3hJE...\""
    exit 1
fi

URL_CALLBACK="$1"

# Verificar que la URL corresponda al puerto 1455 de localhost
if [[ ! "$URL_CALLBACK" =~ localhost:1455 ]]; then
    echo "Error: La URL no parece ser un callback local de Codex (debe contener 'localhost:1455')."
    exit 1
fi

echo "Enviando solicitud de inicio de sesión a Codex en este equipo..."

# Ejecutar curl siguiendo redirecciones (-L)
# Silenciamos la barra de progreso (-s) pero mostramos errores si ocurren (-S)
RESPONSE=$(curl -sSL -D - "$URL_CALLBACK")

# Verificar si la respuesta contiene confirmación de éxito
if echo "$RESPONSE" | grep -q "Signed in to Codex"; then
    echo "=================================================="
    echo "¡Inicio de sesión en Codex completado con éxito!"
    echo "=================================================="
else
    echo "Error: No se pudo verificar el inicio de sesión."
    echo "Respuesta del servidor local:"
    echo "$RESPONSE"
    exit 1
fi
