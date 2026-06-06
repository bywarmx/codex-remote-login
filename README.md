# Codex Remote Login

Este repositorio contiene un conjunto de scripts sencillos en Bash para facilitar el proceso de inicio de sesión de Codex de forma remota, resolviendo problemas de conexión como `ERR_CONNECTION_REFUSED` causados por redirecciones de `localhost:1455`.

## Instalación y Preparación

Para usar estos scripts, primero debes descargarlos y otorgarles permisos de ejecución:

### 1. Clonar el repositorio
Clona el repositorio en la máquina donde desees usar los scripts:
```bash
git clone https://github.com/bywarmx/codex-remote-login.git
cd codex-remote-login
```

### 2. Dar permisos de ejecución
Otorga permisos de ejecución a ambos scripts para poder ejecutarlos:
```bash
chmod +x codex-ssh-tunnel.sh
chmod +x codex-remote-login.sh
```

---

## Uso de los Scripts

### Opción A: Crear un túnel SSH (Recomendado para evitar el error)
Este script se ejecuta en tu **máquina local** y abre un túnel de puertos automático.

1. Ejecuta el script localmente:
   ```bash
   ./codex-ssh-tunnel.sh
   ```
2. Introduce el usuario y la IP o dominio del servidor remoto cuando te lo pida.
3. Una vez conectado a la sesión SSH, ejecuta el comando de inicio de sesión de Codex en la máquina remota:
   ```bash
   codex login
   ```
4. Abre el enlace en el navegador de tu máquina local y completa la autenticación.
5. El navegador se redireccionará de forma exitosa y transparente.

### Opción B: Forzar el login con la URL de redirección (Si ya falló el login)
Si la redirección de tu navegador ya falló mostrando `localhost rechazó la conexión` y no deseas reconfigurar tu sesión SSH de inmediato:

1. Copia la URL completa de la barra de direcciones de tu navegador (debe empezar con `http://localhost:1455/auth/callback?...`).
2. En la terminal de la **máquina remota**, ejecuta el script de login remoto pasando la URL entre comillas:
   ```bash
   ./codex-remote-login.sh "http://localhost:1455/auth/callback?code=tu_codigo_aqui..."
   ```
3. El script simulará la petición localmente y el login se completará con éxito.
