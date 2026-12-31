---
up: "[[Docker]]"
aliases:
  - Bitwarden
  - Passwortmanager
tags:
---
## Links
- Projekt: https://github.com/dani-garcia/vaultwarden
- Docker Getting Started: https://github.com/dani-garcia/vaultwarden/wiki/Using-Docker-Compose

## Was ist Vaultwarden
- Extrem sparsamer, in Rust geschriebener Open-Source-Server kompatibel mit allen offiziellen Bitwarden Apps und Browser-Extensions
- Braucht kaum RAM (~30-50 MB) und ist in 2 Minuten gestartet

## Wichtig: HTTPS ist Pflicht
- Bitwarden Web-UI und Browser-Extensions verweigern ohne echtes HTTPS den Login -> ideal in Kombination mit tailscale serve (siehe [[HTTPS & Eigene Domain]])

## Mit Docker Compose installieren
Ordner anlegen:
```bash
mkdir -p /opt/stacks/vaultwarden
cd /opt/stacks/vaultwarden
```
Datei /opt/stacks/vaultwarden/compose.yaml:
```yaml
services:
  vaultwarden:
    image: vaultwarden/server:latest
    restart: unless-stopped
    environment:
      SIGNUPS_ALLOWED: "true"
    ports:
      - "127.0.0.1:8080:80"
    volumes:
      - ./vw-data:/data
```

1. Starten und per HTTPS im Tailnet freigeben:
```bash
docker compose up -d
sudo tailscale serve --bg http://localhost:8080
```
(Falls Port 443 auf derselben VM schon von [[Opencloud]] belegt ist: eigenen Port nutzen mit `sudo tailscale serve --bg --https=8443 http://localhost:8080`, oder per Tailscale Services eine eigene Subdomain mit `sudo tailscale serve --service=svc:vaultwarden --https=443 http://127.0.0.1:8080` – siehe [[HTTPS & Eigene Domain]])
2. Über eure Tailscale-HTTPS-URL euren Account anlegen
3. Danach SIGNUPS_ALLOWED in der compose.yaml auf "false" ändern und docker compose up -d erneut ausführen (damit sich niemand Fremdes registrieren kann)

## Backup-Hinweis
- Wenn eure Passwort-Datenbank weg ist, habt ihr ein echtes Problem -> vw-data unbedingt in PBS + [[Offsite Backup]] und gelegentlich einen verschlüsselten Export aus der Bitwarden-App ziehen
