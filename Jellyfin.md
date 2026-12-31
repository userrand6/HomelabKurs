---
up: "[[Docker]]"
aliases:
  - Medienserver
  - Media Server
tags:
---
## Links
- Projekt: https://jellyfin.org
- Docker Getting Started: https://jellyfin.org/docs/general/installation/container/
- Hardware-Transcoding Docs: https://jellyfin.org/docs/general/post-install/transcoding/hardware-acceleration/

## Was ist Jellyfin
- Komplett kostenloser Open-Source-Medienserver für eigene Filme, Serien, Musik und Podcasts (wie eigenes Netflix ohne Abo oder Paywall)
- Apps für Browser, Handy (iOS / Android), Apple TV, Android TV, Fire TV und viele Smart-TVs

## Wichtig: Hardware-Encoding am einfachsten im nativen LXC
- Warum Transcoding: Wenn Handy oder Browser ein Video nicht direkt abspielen können (z. B. 4K unterwegs über Mobilfunk), rechnet Jellyfin das Video live um -> per CPU sehr langsam und laut, mit Hardware-Encoding (Intel Quick Sync / AMD VA-API) fast ohne CPU-Last
- Warum ein nativer Proxmox-LXC dafür am einfachsten ist: Ein LXC teilt sich den Linux-Kernel mit dem Host -> die iGPU (/dev/dri/renderD128) lässt sich direkt durchreichen, ganz ohne kompliziertes PCIe-Passthrough (IOMMU / VFIO) wie bei einer VM (und mehrere LXCs können dieselbe iGPU teilen)
- Nativer LXC statt Docker-in-LXC: Bei Docker-in-LXC muss man die /dev/dri-Rechte über 3 Schichten (Host -> LXC -> Container) mappen und bekommt gelegentlich Probleme bei PVE-Kernel-/AppArmor-Updates -> ein nativer Jellyfin-LXC läuft wartungsarm und wird einfach per apt aktualisiert
- Ohne Hardware-Encoding (Direct Play oder einzelne kleine CPU-Streams) läuft Jellyfin natürlich auch einfach in eurer normalen Docker-VM

## Option A: Nativer Jellyfin-LXC auf Proxmox (empfohlen für Hardware-Encoding)
1. Einfachster Weg: fertiges Jellyfin-LXC-Skript von community-scripts.github.io/ProxmoxVE (richtet iGPU-Passthrough und VA-API-Treiber direkt mit ein – Hinweis: fremde Skripte auf dem PVE-Host immer bewusst ausführen, das Projekt ist aber Open Source und im Proxmox-Umfeld Standard)
2. Manuell: Debian-LXC anlegen -> in Proxmox unter LXC -> Resources -> Add -> Device Passthrough /dev/dri/renderD128 (und ggf. /dev/dri/card0) durchreichen -> Jellyfin per apt installieren
3. Danach in der Jellyfin Web-UI unter Dashboard -> Playback -> Transcoding Intel QSV bzw. VA-API aktivieren

## Option B: Mit Docker Compose (schneller Start in der Docker-VM)
Ordner vorab anlegen (verhindert, dass Docker `./media` als `root` anlegt – sonst könnt ihr ohne `sudo` keine Filme hineinkopieren):
```bash
mkdir -p /opt/stacks/jellyfin/config /opt/stacks/jellyfin/cache /opt/stacks/jellyfin/media
cd /opt/stacks/jellyfin
```
Datei /opt/stacks/jellyfin/compose.yaml:
```yaml
services:
  jellyfin:
    image: jellyfin/jellyfin:latest
    restart: unless-stopped
    ports:
      - "8096:8096"
    volumes:
      - ./config:/config
      - ./cache:/cache
      - ./media:/media:ro
```
- Starten mit `docker compose up -d` -> im Browser unter http://DOCKER-IP:8096 einrichten (oder per `sudo tailscale serve --bg --https=8446 http://localhost:8096` bzw. eigene Subdomain per `sudo tailscale serve --service=svc:jellyfin --https=443 http://127.0.0.1:8096` – siehe [[HTTPS & Eigene Domain]])
- **Hinweis Image-Größe:** Das Jellyfin-Image ist ~2,5 GB groß -> im Kurs idealerweise nur über [[Kurs Cache]] / schnelles Netz ziehen.

## Praxis-Tipps
- Medien sauber in Unterordner sortieren (z. B. ./media/movies und ./media/shows mit Name + Jahr) -> Jellyfin findet Cover und Infos automatisch
- Große Film-Archive sprengen schnell den lokalen PBS -> lieber nur ./config sichern und große Medien auf eine separate Platte oder ein NAS (z. B. [[TrueNAS]]) legen
- URL, Port (8096) und Datenpfad in [[Mein Homelab]] eintragen
