# Kurs-Cache (Raspberry Pi / x86_64)

Selbstständiger Multi-Arch-Docker-Stack (ARM64 für Raspberry Pi 4/5 & x86_64) zum Cachen von:
- **APT** (Debian, Proxmox VE, PBS) über `apt-cacher-ng` (Port `3142`)
- **Docker Hub, `ghcr.io`, `lscr.io`, `quay.io`, `registry.k8s.io`** über `rpardini/docker-registry-proxy:0.6.5` (Port `3128`)
- **Setup-/Cleanup-Skripten & Datenspende-Ordner** über einen schlanken HTTP-Server (Port `8080`)

## 1. Setup auf dem Raspberry Pi (64-Bit)

Empfehlung: **USB-SSD** oder schnelle microSD mit mindestens **64 GB** freiem Speicher (Immich + OpenCloud + Paperless + APT-Pakete brauchen zusammen ca. 10–20 GB).

```bash
cd ~/HomelabKurs/kurs-cache
cp .env.example .env
# In .env die statische LAN-IP des Pi eintragen (CACHE_HOST=...)
nano .env
mkdir -p files
docker compose up -d --build
```

Danach erreichbar unter:
- Übersicht & Copy-Paste-Befehle: `http://10.0.2.10:8080/`
- Datenspende-Ordner (`./files/`): `http://10.0.2.10:8080/files/`
- APT-Cache-Report: `http://10.0.2.10:3142/acng-report.html`

## 2. Cache zuhause vorwärmen (optional, spart LTE im Kurs)

Auf einem Test-Rechner einmal `apt.sh` / `docker.sh` ausführen und dann:
- `apt update && apt dist-upgrade` (PVE, PBS, Debian)
- `docker pull` für die dicken Kurs-Images (`opencloudeu/opencloud-rolling:latest`, Immich-Images, `ghcr.io/paperless-ngx/paperless-ngx:latest`, `redis:7-alpine`, `louislam/uptime-kuma:1`, `vaultwarden/server:latest`, `adguard/adguardhome:latest`, `pihole/pihole:latest`, `syncthing/syncthing:latest`).

Optional in `.env` `AUTH_REGISTRIES` mit einem Docker-Hub-Token setzen, falls du vorab viele Pulls machst (Rate-Limit-Schutz).

## 3. Einzeiler für die Teilnehmer

### APT-Cache (PVE / PBS als root)
```bash
curl -fsSL http://10.0.2.10:8080/apt.sh | bash
```

### APT-Cache (Debian-VM)
```bash
curl -fsSL http://10.0.2.10:8080/apt.sh | sudo bash
```

### Docker + ghcr.io (Debian-VM, nach der Docker-Installation)
```bash
curl -fsSL http://10.0.2.10:8080/docker.sh | sudo bash
```

### Tag 4: Aufräumen (entfernt Proxy + Kurs-CA-Zertifikat)
```bash
sudo kurs-cache-off   # auf PVE/PBS ohne sudo: kurs-cache-off
```

## 4. Warum nichts kaputtgeht (Fail-Safe + Tag-4-Hinweis)

- **APT:** Nutzt `Acquire::http::Proxy-Auto-Detect` (`/usr/local/bin/kurs-apt-proxy`). HTTPS-Repos (`download.docker.com`, `pkgs.tailscale.com`) gehen immer `DIRECT`; ist der Pi nicht erreichbar, fällt APT automatisch auf `DIRECT` zurück.
- **Docker:** Ein kleiner Oneshot-Service (`kurs-docker-proxy.service`) prüft beim Start, ob Port `3128` erreichbar ist. Zuhause bleibt `/run/docker-kurs-proxy.env` leer → Docker nutzt direktes Internet.
- **Trotzdem an Tag 4 `kurs-cache-off` ausführen!** Es entfernt das temporäre Kurs-CA-Zertifikat (`/usr/local/share/ca-certificates/kurs-docker-cache.crt`) sauber aus dem System-Truststore.

## 5. Hinweis für Nested-PVE-Teilnehmer

Die bereitgestellten Nested-PVE-VMs sitzen an einer Gigabit-Leitung und brauchen den Pi-Cache **nicht** – die Einzeiler oben sind nur für Teilnehmer mit eigener Hardware im Kurs-LAN.

## 6. Empfohlene ISOs & Dateien für `./files/`

Alles in `./files/` erscheint automatisch unter `http://10.0.2.10:8080/files/` und kann in Proxmox direkt über **Download from URL** oder per `wget` gezogen werden.

Tipp zum automatischen Herunterladen: `./pull-files.sh` (Pflichtdateien) bzw. `./pull-files.sh --all` (inkl. optionaler Tag-3-ISOs).

- **Pflicht (spart am meisten LTE):**
  - Proxmox VE ISO (`proxmox-ve_*.iso`)
  - Proxmox Backup Server ISO (`proxmox-backup-server_*.iso`)
  - Debian 13 Cloud Image (`debian-13-genericcloud-amd64.qcow2`)
  - Installer (Obsidian, Tailscale, BalenaEtcher / Rufus) & `HomelabKurs.zip`
- **Nice-to-have (Tag 3):**
  - Debian 13 Netinst ISO
  - Ubuntu 24.04 LTS Server ISO
  - Home Assistant OS (`haos_ova-*.qcow2.xz`)
  - ggf. TrueNAS Scale ISO
- **Windows-Hinweis:** Windows 10 ist seit Oktober 2025 EOL, und Windows-VMs fressen viel RAM/Disk (plus `virtio-win.iso` für die Treiber). Im Kurs lieber weglassen – oder nur bei Bedarf Windows 11 + `virtio-win.iso` dazulegen.
