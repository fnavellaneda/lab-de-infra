# Plan de IPs

| VLAN | Uso        | Red            | Gateway    | Equipos           |
|------|------------|----------------|------------|-------------------|
| 10   | Gestión    | 10.10.10.0/24  | 10.10.10.1 | PC de admin       |
| 20   | Servicios  | 10.10.20.0/24  | 10.10.20.1 | Debian con Docker |
| 30   | Monitoreo  | 10.10.30.0/24  | 10.10.30.1 | Prometheus, n8n   |

## Enlace de routing

| Equipo  | IP            | AS    |
|---------|---------------|-------|
| OpenWrt | 10.10.99.1/30 | 65001 |
| VM FRR  | 10.10.99.2/30 | 65002 |