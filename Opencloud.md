---
up: "[[Docker]]"
aliases:
  - OpenCloud
  - Cloud
tags:
next: "[[PBS Erstes Backup]]"
---
## Links
- Projekt: https://opencloud.eu
- Docker Getting Started: https://docs.opencloud.eu/admin/getting-started/container/docker-compose/ (Compose-Repo: https://github.com/opencloud-eu/opencloud-compose)

## Was ist OpenCloud
- Moderne, sehr schnelle Open-Source-Cloud für Dateien, Teilen und Synchronisation (Nachfolger von ownCloud Infinite Scale, in Go geschrieben)
- Braucht deutlich weniger RAM und Wartung als Nextcloud -> ideal fürs Homelab

## OpenCloud vs Nextcloud
- OpenCloud: sehr schnell, wenig RAM, Fokus klar auf Dateien & Teilen -> ideal für den Kursstart
- Nextcloud: riesiges Ökosystem (Kalender, Kontakte, Notizen, Deck, Talk, Collabora Office), dafür schwerer (PHP + DB) und etwas wartungsintensiver
- Wer nur eine stabile Datei-Cloud will nimmt OpenCloud (oder Seafile); wer ein komplettes Google-Workspace-Paket will schaut sich später Nextcloud an

## Mit Docker Compose aufsetzen
1. Ordner anlegen (falls noch nicht geschehen, einmalig `sudo mkdir -p /opt/stacks && sudo chown $USER:$USER /opt/stacks` ausführen):
```bash
mkdir -p /opt/stacks/opencloud/config /opt/stacks/opencloud/data
cd /opt/stacks/opencloud
```

2. Datei .env anlegen (URL und Admin-Passwort anpassen, Passwort im Passwortmanager sichern):
```
nano .env
```

```env
OC_URL=https://docker.euer-tailnet.ts.net
IDM_ADMIN_PASSWORD=HIER-SICHERES-PASSWORT
OC_INSECURE=false
```

3. Datei compose.yaml anlegen:
```yaml
services:
  opencloud:
    image: opencloudeu/opencloud-rolling:latest
    restart: unless-stopped
    ports:
      - "127.0.0.1:9200:9200"
    volumes:
      - ./config:/etc/opencloud
      - ./data:/var/lib/opencloud
    entrypoint: ["/bin/sh", "-c"]
    command: ["opencloud init || true; opencloud server"]
    environment:
      OC_URL: ${OC_URL}
      OC_INSECURE: ${OC_INSECURE}
      PROXY_TLS: "false"
      IDM_ADMIN_PASSWORD: ${IDM_ADMIN_PASSWORD}
      IDM_CREATE_DEMO_USERS: "false"
```

4. Starten und Logs kurz prüfen:
```bash
docker compose up -d
docker compose logs -f
```
(Logs mit Strg+C beenden, die Container laufen weiter; Login ist admin + euer Passwort aus der .env. Hinweis: Die Meldung `Could not create config: config file already exists` bei späteren Neustarts ist harmlos und kommt von `opencloud init || true`.)

## HTTPS über Tailscale Serve
Viele Cloud-Apps und Mobile-Clients verlangen echtes HTTPS. Auf der Docker-VM (mit installiertem [[Tailscale Installieren]]):
```bash
sudo tailscale serve --bg http://localhost:9200
```
(Port ggf. an eure compose.yaml anpassen) -> danach mit gültigem Zertifikat unter https://docker.euer-tailnet.ts.net erreichbar.

Achtung: tailscale serve belegt pro VM standardmäßig Port 443 für genau einen Dienst. Wenn auf derselben Docker-VM mehrere Dienste HTTPS brauchen, habt ihr drei einfache Optionen (siehe [[HTTPS & Eigene Domain]]):
- Eigener HTTPS-Port (z. B. `sudo tailscale serve --bg --https=8443 http://localhost:8080`)
- Tailscale Services für eine eigene Subdomain pro Dienst (z. B. `sudo tailscale serve --service=svc:opencloud --https=443 http://127.0.0.1:9200` -> https://opencloud.euer-tailnet.ts.net, dann auch OC_URL entsprechend anpassen)
- Tailscale-Sidecars oder Reverse Proxy mit eigener Domain

## Nach dem Setup
- URL, Port und Datenpfad direkt in [[Mein Homelab]] eintragen
- Updates später einfach im Ordner mit: docker compose pull && docker compose up -d
