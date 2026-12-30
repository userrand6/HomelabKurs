---
up: "[[Docker]]"
aliases:
  - Google Fotos Ersatz
  - Fotos
tags:
---
## Links
- Projekt: https://immich.app
- Docker Getting Started: https://immich.app/docs/install/docker-compose

## Was ist Immich
- Open-Source-Ersatz für Google Fotos / Apple Fotos
- Handy-App (iOS & Android) lädt neue Fotos automatisch auf euren Server hoch
- Lokale KI-Suche (Gesichter, Orte, Objekte) läuft komplett auf eurem eigenen Server

## Mit Docker Compose installieren
Empfohlen: mindestens 4 GB RAM in der Docker-VM (für Machine Learning / Thumbnails).

1. Offizielle Compose- und Env-Datei herunterladen:
```bash
mkdir -p ~/docker/immich
cd ~/docker/immich
wget -O docker-compose.yml https://github.com/immich-app/immich/releases/latest/download/docker-compose.yml
wget -O .env https://github.com/immich-app/immich/releases/latest/download/example.env
```
2. In der .env mindestens UPLOAD_LOCATION und DB_PASSWORD anpassen (MVP-Beispiel):
```env
UPLOAD_LOCATION=./library
DB_DATA_LOCATION=./postgres
TZ=Europe/Berlin
IMMICH_VERSION=release
DB_PASSWORD=HIER-SICHERES-PASSWORT-OHNE-SONDERZEICHEN
DB_USERNAME=postgres
DB_DATABASE_NAME=immich
```
3. Starten:
```bash
docker compose up -d
```
4. Im Browser auf http://DOCKER-IP:2283 (oder per tailscale serve --bg --https=8443 http://localhost:2283, falls Port 443 auf der VM schon von OpenCloud belegt ist – siehe [[HTTPS & Eigene Domain]]) den Admin-Account anlegen
5. Immich App am Handy installieren -> Server-URL eintragen -> Auto-Backup aktivieren

## Backup-Hinweis
- Fotos liegen im UPLOAD_LOCATION Ordner, die Datenbank in DB_DATA_LOCATION -> beides über PBS (VM-Backup) und zusätzlich über [[Offsite Backup]] absichern!
