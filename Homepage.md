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
1. Ordner vorab anlegen (verhindert, dass Docker `./config` als `root` erstellt):
```bash
mkdir -p /opt/stacks/homepage/config
cd /opt/stacks/homepage
```

2. Datei `/opt/stacks/homepage/compose.yaml` anlegen:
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
3. Starten mit `docker compose up -d` -> zuerst einmal im Browser unter `http://DOCKER-IP:3000` öffnen (erst beim ersten Seitenaufruf erzeugt Homepage die Beispiel-Dateien `services.yaml` und `bookmarks.yaml` in `./config/`).
4. Dienste und Lesezeichen einfach in `./config/services.yaml` und `./config/bookmarks.yaml` eintragen (Änderungen erscheinen sofort nach Neuladen).

- **Port-3000-Hinweis:** Falls ihr auch [[AdGuard Home & Pi-hole|AdGuard Home]] einrichtet, nutzt AdGuard beim ersten Setup ebenfalls Port 3000 -> ggf. in Homepage z. B. `"3005:3000"` verwenden oder das AdGuard-Setup zuerst abschließen.
