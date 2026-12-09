# HTTP Flow Monitoring

Open-source platform that measures the **delay, jitter and bandwidth** of HTTP traffic through an API gateway (Kong), a reverse proxy (NGINX), a firewall (iptables), a router (Linux, tc netem) and a load balancer (HAProxy). Everything runs in Docker on one laptop. Prometheus stores the measures and Grafana shows them.

Authors: Salma and Youssef. Supervisor: Hubert.


## What is in this repository

| Folder or file | Role |
| --- | --- |
| `docker-compose.yml` | main services (monitoring stack, Kong, NGINX, backend) |
| `docker-compose.override.yml` | added services: firewall, app-primary, app-backup, HAProxy, lan-server, router |
| `backend/` | small Node.js server (the `/big` page returns 100 KB for bandwidth tests) |
| `blackbox/` | Blackbox exporter, the probe that measures each path |
| `prometheus/` | Prometheus configuration (scrape every 5 s) |
| `kong/`, `nginx/`, `firewall/`, `haproxy/`, `router/` | configuration of each component |
| `docs/` | documentation |

## Requirements

- Windows 10 or 11 with WSL2 and Ubuntu, or any Linux
- Docker Engine with the Compose plugin
- git

## 1. Start the platform

In an Ubuntu terminal:

```
sudo service docker start
git clone https://github.com/Salma-reg/http-monitoring-demo.git
cd http-monitoring-demo
docker compose up -d --build
docker compose ps
```


## 2. Open the tools

| Tool | Address |
| --- | --- |
| Grafana | http://localhost:3000 |
| Prometheus | http://localhost:9090 |
| HAProxy (web) | http://localhost:8082 |
| HAProxy stats | http://localhost:8404/stats |

In Grafana, open the "HTTP Monitoring" dashboard and set the time range to the last 15 minutes.

## 3. Reproduce the tests

**Bandwidth.** 25 then 100 requests per second on the 100 KB page. Expect about 20 then 80 Mbit/s.

```
hey -z 60s -c 1 -q 25 http://localhost:8082/big
hey -z 60s -c 1 -q 100 http://localhost:8082/big
```

**Failover.** Keep a load running, then stop and restart the primary server. Watch the "HAProxy server status" panel: the backup takes over in about 3 s, and the primary takes the traffic back by itself.

```
docker compose stop app-primary
docker compose start app-primary
```

**Router delay and jitter.** Inject a delay and a jitter (in ms) on the router, then read the "Delay and jitter through the router" panel. The measured delay is about 4 times the setting, because one probe makes two round trips and each crosses the router twice.

```
docker compose exec router sh /set-netem.sh 20 20
docker compose exec router sh /set-netem.sh 0 0
```


## 4. How the delay is measured

The Blackbox exporter sends one request per path every 5 seconds. The delay added by a component is the difference between two paths: the path through the component minus the direct path to the backend. Jitter is the standard deviation of the delay over time. Results are 5-minute averages.


## Limits and future work

- One laptop: all containers share the same resources.
- The firewall test is one run with low traffic. Next: 3,000 to 5,000 rules under heavy traffic.
- Next: routing tables with FRR, a comparison of NGINX with another implementation, Snort or OPNsense.
