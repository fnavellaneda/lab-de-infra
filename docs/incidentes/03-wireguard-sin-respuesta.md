# Incidente 03: túnel WireGuard sin tráfico de vuelta

**Síntoma:** `wg show` en r2 mostraba `0 B received`.

**Diagnóstico:** OSPF tenía la ruta correcta, pero `ip route get 172.16.0.1` mostraba salida por el NAT.
Una ruta /32 creada por el túnel le ganaba a la /24 de OSPF.

**Solución:** `nohostroute='1'` en wg0 y borrar la ruta /32.

**Después del reinicio:** el ruteo quedó bien pero el túnel no respondía. Con tcpdump se vio que los
paquetes llegaban a isp; reiniciar wg0 en isp lo resolvió (causa probable: estado anterior, sin confirmar).

**Aprendizaje:** comprobar qué ruta usa realmente el kernel, no solo la tabla del protocolo.
