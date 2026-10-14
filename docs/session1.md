# Session 1 : mise en place de l'environnement

Date : 14/10/2026

## Objectif
Installer l'environnement et afficher une première métrique (délai et gigue) dans Grafana.

## Environnement
- Laptop HP EliteBook, 16 Go RAM, Windows 10
- WSL2 + Ubuntu
- Docker Engine installé dans Ubuntu (Docker Desktop impossible : Windows 10 trop ancien)

## Ce qui a été installé
- WSL2 et Ubuntu
- Docker Engine et Docker Compose

## Architecture
nginx (service surveillé) <- Blackbox (sonde HTTP) <- Prometheus (stockage) <- Grafana (affichage)

## Fichiers du projet
- docker-compose.yml : lance les 4 conteneurs
- blackbox/blackbox.yml : configure la sonde HTTP
- prometheus/prometheus.yml : indique à Prometheus quoi mesurer (toutes les 5 s)

## Commandes principales
    docker compose up -d     # démarrer
    docker compose ps        # vérifier
    docker compose down      # arrêter

## Accès
- nginx : http://localhost:8081
- Prometheus : http://localhost:9090
- Grafana : http://localhost:3000

## Métriques
- Délai : probe_duration_seconds
- Gigue : stddev_over_time(probe_duration_seconds[1m])

## Résultat
Tableau de bord Grafana "HTTP Monitoring" : le délai est de 2 à 6 ms, la gigue d'environ 1 ms (tout est en local).

![Tableau de bord](dashboard-session1.png)

## Prochaine session
HAProxy, deux backends, passerelle API.
