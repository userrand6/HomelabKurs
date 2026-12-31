---
up: "[[Docker]]"
aliases:
  - Docker Befehle
  - Docker Compose Cheat Sheet
tags:
  - cheatsheet
---
## Docker Compose (im Ordner mit der compose.yaml)
| Befehl | Bedeutung |
| --- | --- |
| docker compose up -d | Dienste im Hintergrund starten (oder Änderungen anwenden) |
| docker compose up -d --force-recreate | Container komplett neu erstellen (hilft z. B. nach .env-Änderungen) |
| docker compose down | Dienste stoppen & Container entfernen (Volumes/Daten bleiben) |
| docker compose pull | Neueste Images herunterladen |
| docker compose pull && docker compose up -d | Standard-Update für einen Stack |
| docker compose ps | Status der Dienste in diesem Ordner |
| docker compose logs -f | Logs live ansehen (Strg+C stoppt) |
| docker compose restart | Dienste neu starten |

## Docker allgemein
| Befehl | Bedeutung |
| --- | --- |
| docker ps | Laufende Container anzeigen (docker ps -a zeigt auch gestoppte) |
| docker logs -f name | Logs eines Containers live ansehen |
| docker exec -it name sh | Shell im laufenden Container öffnen (oder bash) |
| docker stats | CPU- und RAM-Verbrauch aller Container live |
| docker volume ls | Alle Docker-Volumes anzeigen |
| docker network ls | Alle Docker-Netzwerke anzeigen (Details: docker network inspect name) |
| docker image prune | Ungenutzte alte Images löschen |
| docker system prune | Gestoppte Container, ungenutzte Netzwerke & alte Images aufräumen (Vorsicht bei --volumes!) |
| docker system df | Speicherverbrauch von Docker anzeigen |
| docker info \| grep "Docker Root Dir" | Zeigt wo Docker selbst seine Daten speichert |

## Typische Speicherorte (Storage)
- Eigene Stacks & Bind-Mounts: /opt/stacks/ (Standard im Kurs & bei Dockge), ~/docker/ oder /mnt/docker-volumes (einen Ort aussuchen und konsequent bleiben)
- /var/lib/docker/volumes: Standard-Speicherort für benannte Docker-Volumes
- /var/run/docker.sock: Docker-Socket (brauchen Tools wie [[Homepage]] – möglichst nur lesend mit :ro einbinden)
- Bind-Mounts brauchen immer absolute Pfade (kein ~ in docker run)

## Netzwerke & Limits (kurz)
- Netzwerk-Treiber: bridge (Standard, pro Stack isoliert), host (Container nutzt direkt die Ports vom Host), external: true (bestehendes Netzwerk zwischen Stacks teilen)
- RAM-/CPU-Limit in der compose.yaml: unter deploy -> resources -> limits (z. B. memory: 512M, cpus: '0.50') verhindert, dass ein einzelner Dienst die ganze VM voll macht
- Tipp für Web-UI: Dockge verwaltet Compose-Stacks bequem im Browser (Standard-Ordner /opt/stacks)
