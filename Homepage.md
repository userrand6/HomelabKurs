---
up: "[[Docker]]"
aliases:
  - Dashboard
  - Startseite
tags:
---
## Links
- Projekt: https://gethomepage.dev
- Docker Getting Started: https://gethomepage.dev/installation/docker/

## Was ist Homepage
- Schnelle, sehr aufgeräumte Startseite (Dashboard) für alle eure Homelab-Dienste
- Zeigt neben Links auch Live-Widgets (z. B. CPU/RAM von Proxmox, laufende Docker-Container, AdGuard-Statistiken, Immich-Fotos)

## Mit Docker Compose installieren
Datei ~/docker/homepage/compose.yaml:
```yaml
services:
  homepage:
    image: ghcr.io/gethomepage/homepage:latest
    restart: unless-stopped
    environment:
      HOMEPAGE_ALLOWED_HOSTS: "*"
    ports:
      - "3000:3000"
    volumes:
      - ./config:/app/config
      - /var/run/docker.sock:/var/run/docker.sock:ro
```
1. Starten mit docker compose up -d -> erreichbar unter http://DOCKER-IP:3000
2. Dienste und Lesezeichen einfach in ./config/services.yaml und ./config/bookmarks.yaml eintragen (Änderungen erscheinen sofort nach Neuladen)
