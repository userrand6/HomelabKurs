---
up: "[[Docker]]"
aliases:
  - Docker Setup
  - Was ist Docker
tags:
next: "[[Opencloud]]"
---
## Was ist Docker (kurz)
- Container verpacken eine App inkl. aller Abhängigkeiten in ein fertiges Paket -> läuft auf jedem Linux-System identisch
- Unterschied zur VM: Container teilen sich den Linux-Kernel der Docker-VM (extrem leichtgewichtig, startet in Sekunden)
- Image vs Container: Image ist der Bauplan, Container ist die laufende Instanz
- Volumes: Ordner auf der VM, in denen Daten dauerhaft liegen (sonst wären Daten beim Neustart/Update weg)
- Docker Compose: Eine YAML-Datei (compose.yaml), die alle Einstellungen, Ports und Volumes für einen Dienst beschreibt

## Docker in der Debian-VM installieren
Voraussetzung: Neue VM aus dem Template ([[VM Template Aufsetzen]]) geklont und per [[SSH]] verbunden.

1. Offizielles Docker apt-Repository und GPG-Key hinzufügen:
```bash
# Add Docker's official GPG key:
sudo apt update
sudo apt install ca-certificates curl
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL https://download.docker.com/linux/debian/gpg -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Add the repository to Apt sources:
sudo tee /etc/apt/sources.list.d/docker.sources <<EOF
Types: deb
URIs: https://download.docker.com/linux/debian
Suites: $(. /etc/os-release && echo "$VERSION_CODENAME")
Components: stable
Architectures: $(dpkg --print-architecture)
Signed-By: /etc/apt/keyrings/docker.asc
EOF

sudo apt update
```

2. Docker inkl. Compose-Plugin installieren:
```bash
sudo apt install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin
```

3. Eigenen User zur docker-Gruppe hinzufügen (damit ihr kein sudo vor jedem docker-Befehl braucht):
```bash
sudo usermod -aG docker $USER
```
Danach einmal ausloggen und wieder per SSH einloggen.

4. Prüfen ob alles läuft:
```bash
sudo systemctl status docker
sudo docker compose version
sudo docker run --rm hello-world
exit
```

## Ordnung halten
- Pro Dienst ein eigener Ordner, z. B. ~/docker/opencloud/ mit compose.yaml und .env
- Wichtigste Befehle stehen im [[Docker Cheat Sheet]]
