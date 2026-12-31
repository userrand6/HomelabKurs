---
up: "[[Netzwerk]]"
aliases:
  - HTTPS
  - Eigene Domain
  - Reverse Proxy
  - Tailscale Serve
tags:
---
## Warum HTTPS im Homelab
- Keine nervigen Browser-Zertifikatswarnungen mehr
- Manche Apps (z. B. [[Vaultwarden]], [[Opencloud]], Passkeys, Mobile Apps) funktionieren ohne gültiges HTTPS gar nicht

## Stufe 1: Kostenlos ohne eigene Domain (Tailscale Serve)
- Voraussetzung: MagicDNS und HTTPS Certificates im Tailscale Admin-Panel aktiviert (siehe [[Tailscale Installieren]])
- Für einen Dienst auf dem Host (auf Debian-VMs als normaler User mit `sudo`, oder einmalig `sudo tailscale set --operator=$USER` ausführen):
```bash
sudo tailscale serve --bg http://localhost:PORT
```
- Vorteil: Gültiges Let's Encrypt Zertifikat in 10 Sekunden, kein offener Port, kostenlos
- Achtung: Ein normaler tailscale serve Befehl belegt Port 443 der VM für genau einen Dienst -> für einen zweiten Dienst auf derselben VM einfach `--https=8443` (usw.) ergänzen (z. B. `sudo tailscale serve --bg --https=8443 http://localhost:8080`)
- Noch schicker (eigene Subdomain pro Dienst auf derselben VM ohne Docker-Sidecars): Tailscale Services nutzen:
```bash
sudo tailscale serve --service=svc:opencloud --https=443 http://127.0.0.1:9200
```
	- Ergibt https://opencloud.euer-tailnet.ts.net auf Port 443 (Voraussetzung: VM hat im Tailscale Admin-Panel ein ACL-Tag wie tag:server und der Service svc:opencloud wird dort unter Services einmal angelegt/genehmigt)
- Für mehrere Docker-Dienste mit jeweils eigenem Namen (z. B. immich.tailnet.ts.net, vault.tailnet.ts.net): Tailscale als Docker-Sidecar-Container pro Stack nutzen

## Stufe 2: Eigene Domain (ca. 5-10 Euro pro Jahr)
- Domain kaufen (z. B. .de oder .eu bei Hetzner, INWX, Cloudflare oder Netcup)
- Reverse Proxy auf der Docker-VM aufsetzen (z. B. Caddy oder Nginx Proxy Manager)
- Trick für maximale Sicherheit ohne offene Router-Ports:
	- DNS-Eintrag (A-Record) der Domain zeigt auf eure private Tailscale- oder Heimnetz-IP (z. B. *.home.meinedomain.de -> 100.x.x.x)
	- Zertifikate per DNS-01 Challenge automatisch von Let's Encrypt holen (braucht nur einen API-Token beim DNS-Anbieter, keinen Port 80/443 von außen!)
- Ergebnis: Schöne URLs wie fotos.meinedomain.de mit echtem HTTPS, aber trotzdem nur über euer Tailscale / Heimnetz erreichbar
