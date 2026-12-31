---
up: "[[Netzwerk]]"
aliases:
  - Tailscale Befehle
tags:
  - cheatsheet
---
## Verbindung & Status
| Befehl | Bedeutung |
| --- | --- |
| tailscale up | Verbinden / einloggen |
| tailscale down | Verbindung trennen |
| tailscale status | Alle Geräte im Tailnet und deren IPs/Status anzeigen |
| tailscale ip -4 | Eigene Tailscale-IPv4 anzeigen |
| tailscale ping gerät | Prüfen ob Verbindung direkt (direct) oder über Relay (DERP) läuft |

## Subnet Router & HTTPS (Serve)
| Befehl | Bedeutung |
| --- | --- |
| tailscale up --advertise-routes=192.168.178.0/24 | Lokales Subnetz freigeben (im Admin-Panel genehmigen) |
| tailscale serve --bg https+insecure://localhost:8006 | Lokalen HTTPS-Dienst (z. B. PVE) mit gültigem Cert freigeben |
| tailscale serve --bg http://localhost:8080 | Lokalen HTTP-Dienst (z. B. Docker-App) per HTTPS freigeben |
| tailscale serve --bg --https=8443 http://localhost:8080 | Zweiten Dienst auf derselben VM über eigenen HTTPS-Port freigeben |
| tailscale serve --service=svc:opencloud --https=443 http://127.0.0.1:9200 | Eigene Subdomain pro Dienst auf derselben VM (Tailscale Services, braucht ACL-Tag) |
| tailscale serve status | Aktive Serve-Weiterleitungen anzeigen |
| tailscale serve reset | Alle Serve-Regeln zurücksetzen |

## Troubleshooting & Admin
| Befehl / URL | Bedeutung |
| --- | --- |
| tailscale netcheck | NAT-Typ und Latenz zu Relay-Servern prüfen |
| tailscale version | Installierte Version anzeigen |
| login.tailscale.com/admin | Admin-Panel (Key Expiry aus, Routen freigeben, MagicDNS/HTTPS) |
