# Experiment 2: Kong API gateway in front of NGINX

Date: 04/11/2026

## Goal
Measure the extra delay introduced by an API gateway (Kong) placed in front of NGINX.

## Setup
- Kong 3.8 in DB-less mode (one config file, no database): kong/kong.yml
- Kong forwards all traffic to http://nginx:80, path unchanged
- Kong proxy on port 8000, admin API on port 8001
- Chain: probe -> Kong -> NGINX -> Node.js

## The five paths
| Path | Flow |
|---|---|
| A | Node.js directly |
| B | NGINX -> Node.js |
| C | NGINX alone (/direct) |
| D | Kong -> NGINX -> Node.js |
| E | Kong -> NGINX alone (/direct) |

## Results (5-minute averages)
| Path | Average delay |
|---|---|
| A | about 5.7 ms |
| B | about 7.2 ms |
| C | about 3.65 ms |
| D | about 8.2 ms |
| E | about 5.0 ms |

- NGINX overhead (B - A): about 1.5 ms
- Kong overhead (D - B): about 1.0 ms
- Kong overhead, second check (E - C): about 1.35 ms

## Conclusion
Kong adds about 1 to 1.4 ms per request, which is comparable to NGINX.
Both measurements of the Kong overhead agree, so the result is reliable.

## Issues faced
| Issue | Cause | Solution |
|---|---|---|
| Kong lines missing from the graph | Time range was a fixed past window | Set the range to "Last 15 minutes" |
| Kong average started at about 670 ms | Kong was still starting, slow first probes polluted the 5-minute average | Waited for the window to pass (a median would also avoid this) |

## Next
Firewall experiment: measure the delay as the number of rules increases.
