# Experiment 1: NGINX in front of a Node.js backend

Date: 04/11/2026

## Goal
Measure the extra delay introduced by an NGINX reverse proxy placed in front of a Node.js backend.

## Setup
- node-backend: small Node.js HTTP server (port 3000), answers "hello from node"
- nginx: reverse proxy (port 80). Path /direct is answered by NGINX itself, all other paths are forwarded to Node.js
- Blackbox exporter probes three targets every 5 s, Prometheus stores the results, Grafana displays them

## The three paths
- A: probe -> Node.js directly (http://node-backend:3000)
- B: probe -> NGINX -> Node.js (http://nginx:80)
- C: probe -> NGINX, answered by NGINX alone (http://nginx:80/direct)

## Metric
probe_duration_seconds, averaged over 5 minutes:
avg_over_time(probe_duration_seconds{instance!="http://backend:80"}[5m])

## Results (5-minute averages)
| Path | Average delay |
|---|---|
| A: Node.js directly | about 5.9 ms |
| B: NGINX + Node.js | about 7.5 ms |
| C: NGINX alone | about 3.7 ms |

- NGINX overhead (B - A): about 1.5 ms
- Node.js contribution (B - C): about 3.8 ms

![Delay per path](nginx-nodejs.png)

## Conclusion
NGINX adds a small delay of about 1.5 ms per request. Most of the delay comes from the Node.js backend.

## Issues faced
| Issue | Cause | Solution |
|---|---|---|
| Old line "backend:80" still in the graph | Service from session 1 no longer exists | Excluded it: instance!="http://backend:80" |
| Averages and raw values hard to tell apart | Same legend names | Custom legend: avg {{instance}} |
| Values shown as 0.004 | Unit not set | Standard options > Unit > seconds (s) |

## Next
Add an API gateway (Kong) and measure its overhead the same way.
