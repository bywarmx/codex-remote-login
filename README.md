# Codex Remote Login

Este repositorio contiene un conjunto de scripts sencillos en Bash para facilitar el proceso de inicio de sesión de Codex de forma remota, resolviendo problemas de conexión como `ERR_CONNECTION_REFUSED` causados por redirecciones fallidas de `localhost:1455`.

## Scripts Incluidos

### 1. `codex-ssh-tunnel.sh` (Ejecutar en tu máquina LOCAL)
Este script te ayuda a establecer un túnel SSH interactivo que redirige el puerto `1455` de tu máquina local al puerto `1455` de la máquina remota de forma automática.

**Uso:**
1. Ejecuta el script:
   ```bash
   ./codex-ssh-tunnel.sh
   ```
2. Introduce el usuario y la IP/dominio del servidor remoto cuando se te solicite.
3. Una vez conectado al SSH, inicia el login de Codex en el servidor (`codex login`).
4. Completa la autenticación en tu navegador local.
5. ¡Listo! El navegador completará la autenticación de forma transparente.

---

### 2. `codex-remote-login.sh` (Ejecutar en la máquina REMOTA)
Si no quieres o no puedes abrir un túnel SSH y la autenticación ya falló en tu navegador local, puedes usar este script en el servidor remoto para enviarle directamente el token de autenticación a Codex.

**Uso:**
1. Copia la URL completa de redirección (la que empieza con `http://localhost:1455/...` y que falló en tu navegador).
2. En la máquina remota, ejecuta el script pasándole la URL entre comillas dobles:
   ```bash
   ./codex-remote-login.sh "http://localhost:1455/auth/callback?code=tu_codigo_aqui..."
   ```
3. El script simulará localmente la petición y completará el inicio de sesión.
