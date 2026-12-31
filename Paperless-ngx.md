---
up: "[[Docker]]"
aliases:
  - Paperless
  - Dokumente
  - OCR
tags:
---
## Links
- Projekt: https://docs.paperless-ngx.com (GitHub: https://github.com/paperless-ngx/paperless-ngx)
- Docker Getting Started: https://docs.paperless-ngx.com/setup/

## Was ist Paperless-ngx
- Digitaler Aktenordner: Briefe, Rechnungen und Verträge per Handy abfotografieren oder PDF hochladen
- Automatische Texterkennung (OCR) -> ihr findet jedes Dokument in Sekunden über Volltextsuche, Tags und Korrespondenten

## Mit Docker Compose installieren
1. Ordner anlegen:
```bash
mkdir -p /opt/stacks/paperless/data /opt/stacks/paperless/media /opt/stacks/paperless/consume /opt/stacks/paperless/export
cd /opt/stacks/paperless
```

2. Datei .env anlegen (Secret Key und Passwort unbedingt ändern und im Passwortmanager sichern):
```env
PAPERLESS_SECRET_KEY=HIER-LANGEN-ZUFAELLIGEN-STRING-EINTRAGEN
PAPERLESS_OCR_LANGUAGE=deu+eng
PAPERLESS_TIME_ZONE=Europe/Berlin
PAPERLESS_ADMIN_USER=admin
PAPERLESS_ADMIN_PASSWORD=HIER-SICHERES-PASSWORT
# Pflicht sobald ihr per HTTPS / tailscale serve zugreift (sonst CSRF-Fehler 403 beim Login!):
# PAPERLESS_URL=https://docker.euer-tailnet.ts.net:8444
```

3. Datei compose.yaml anlegen (MVP mit SQLite + Redis):
```yaml
services:
  broker:
    image: redis:7-alpine
    restart: unless-stopped
    volumes:
      - ./redisdata:/data

  webserver:
    image: ghcr.io/paperless-ngx/paperless-ngx:latest
    restart: unless-stopped
    depends_on:
      - broker
    ports:
      - "8000:8000"
    env_file:
      - .env
    environment:
      PAPERLESS_REDIS: redis://broker:6379
      PAPERLESS_DBENGINE: sqlite
    volumes:
      - ./data:/usr/src/paperless/data
      - ./media:/usr/src/paperless/media
      - ./export:/usr/src/paperless/export
      - ./consume:/usr/src/paperless/consume
```

4. Starten (Image ist ~4,2 GB groß; beim ersten Start ca. 1 Minute warten, während SQLite-Migrationen und der Admin-User angelegt werden):
```bash
docker compose up -d
docker compose logs -f
```
5. Im Browser auf Port 8000 öffnen (oder per `sudo tailscale serve --bg --https=8444 http://localhost:8000` bzw. eigene Subdomain per `sudo tailscale serve --service=svc:paperless --https=443 http://127.0.0.1:8000` – siehe [[HTTPS & Eigene Domain]]. **Wichtig:** Wenn ihr `tailscale serve` nutzt, `PAPERLESS_URL` in der `.env` einkommentieren (das `#` entfernen) und anpassen, danach `docker compose up -d` erneut ausführen, sonst schlägt der Login mit CSRF-Fehler 403 fehl!)

## Praxis-Tipps
- Alles was ihr in den consume-Ordner werft, wird automatisch eingelesen und verschlagwortet
- Handy-Apps zum direkten Scannen: Paperless Mobile (iOS/Android) oder Swift Paperless
- Die Ordner data und media unbedingt mit ins Backup nehmen
