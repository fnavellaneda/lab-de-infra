# InfraLab

![CI](https://github.com/fnavellaneda/lab-de-infra/actions/workflows/ci.yml/badge.svg)
Laboratorio de redes virtualizado en VirtualBox, orientado a tareas de NOC y administración de sistemas.

- **Redes:** VLANs con firewall entre zonas, OSPF, BGP y túnel WireGuard (OpenWrt + FRR).
- **Monitoreo:** Prometheus y Grafana, con alertas a Discord por router, OSPF, BGP y túnel.
- **Automatización:** backups y despliegue de métricas con Ansible, y validaciones con GitHub Actions.
- **Operación:** [incidentes documentados](docs/incidentes) y [pruebas](docs/pruebas).

## Topología

![Topología](docs/topologia.svg)

Cada router tiene su propio NAT de VirtualBox para salir a internet.

## Plan de direccionamiento

| Router | Interfaz | IP | Función |
|---|---|---|---|
| openwrt | br-lan | 192.168.1.1/24 | LAN |
| openwrt | br-lan.10/.20/.30 | 10.10.10.1, .20.1, .30.1 (/24) | Gateways VLAN |
| openwrt | eth2 | 10.10.99.1/30 | Enlace a r2 |
| openwrt | eth3 | 10.10.100.1/30 | Enlace a isp |
| r2 | eth2 | 10.10.99.2/30 | Enlace a openwrt |
| r2 | br-lan | 192.168.2.1/24 | LAN |
| r2 | wg0 | 10.200.0.2/30 | Túnel |
| isp | eth2 | 10.10.100.2/30 | Enlace a openwrt |
| isp | br-lan | 172.16.0.1/24 | LAN |
| isp | wg0 | 10.200.0.1/30 | Túnel |

## Redes anunciadas

| Router | Por BGP | Por OSPF |
|---|---|---|
| isp | 172.16.0.0/24 | No usa OSPF |
| openwrt | VLANs, 10.10.99.0/30 y lo de OSPF | VLANs, enlaces y lo de BGP |
| r2 | No usa BGP | 10.10.99.0/30, 192.168.2.0/24 |

## Notas de diseño

- openwrt redistribuye OSPF a BGP y BGP a OSPF, sin filtros (pendiente: route-maps).
- Transporte de WireGuard: r2 llega a 172.16.0.1 por OSPF vía openwrt. Se usa `nohostroute=1` y el túnel solo enruta la IP /32 del otro extremo.
- Pendiente: aislar las VLANs con firewall.

## Segmentación

| Origen | Puede llegar a |
|---|---|
| VLAN 10 (gestión) | Todo |
| VLAN 30 (monitoreo) | Routers, servicios e internet |
| VLAN 20 (servicios) | Solo internet |

Probado desde la VLAN 20: internet responde; monitoreo y r2 quedan bloqueados.

## Monitoreo en funcionamiento

![Dashboard de Grafana](docs/capturas/dashboard.png)

![Alerta y recuperación en Discord](docs/capturas/alertas.png)
