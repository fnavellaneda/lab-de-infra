# Incidente 01: OpenWrt se reinicia en bucle en VirtualBox

- **Fecha:** 23/12/2026
- **Entorno:** OpenWrt 25.12.7 x86-64 en VirtualBox (host Windows)

## Síntoma
La VM arrancaba, se reiniciaba sola y no llegaba a la consola.

## Diagnóstico
En la consola se veía `Kernel panic - not syncing: Fatal exception`.
Causa probable: KVM de VirtualBox.

## Solución
`VBoxManage modifyvm openwrt --paravirtprovider none`

## Resultado
Resuelto, se llego a la terminal.

## Aprendizaje
Ante un reinicio en bucle, capturar la pantalla, verificar sintomas, arreglar y documentar.