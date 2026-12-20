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
| docker image prune | Ungenutzte alte Images löschen |
| docker system df | Speicherverbrauch von Docker anzeigen |
