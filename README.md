# InfraLab

![CI](https://github.com/fnavellaneda/lab-de-infra/actions/workflows/ci.yml/badge.svg)
## Topología

```mermaid
flowchart TB
  isp["isp · AS 65100<br>wg0 10.200.0.1"]
  owrt["openwrt · AS 65001<br>VLAN 10, 20, 30"]
  r2["r2<br>wg0 10.200.0.2"]
  cli["cliente Alpine<br>10.10.10.10"]
  isp <-->|"BGP: .100.2 - .100.1"| owrt
  owrt <-->|"OSPF: .99.1 - .99.2"| r2
  r2 -. "WireGuard (pasa por openwrt)" .- isp
  owrt ---|"VLAN 10"| cli
```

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
