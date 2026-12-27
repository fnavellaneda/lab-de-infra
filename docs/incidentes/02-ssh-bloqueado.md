# Incidente 02: SSH bloqueado por el firewall

**Síntoma:** la conexión por SSH al router se cortaba antes de pedir la clave.

**Causa:** la regla permitía el origen 10.0.2.2, pero el router veía a la PC como 10.0.3.2.

**Solución:** corregir `src_ip` en la regla `SSH-lab`.

**Aprendizaje:** verificar con qué IP llega el origen antes de restringirlo.
