---
up: "[[Netzwerk]]"
aliases:
  - Port Forwarding
  - Portweiterleitung
  - DynDNS
tags:
next: "[[VM Template Aufsetzen]]"
---
## Port Forwarding (Portweiterleitung)
- Durch NAT (siehe [[IP Addressen]]) blockt euer Router standardmäßig alle Verbindungen von außen ab
- Mit Port Forwarding definiert ihr eine Ausnahme: Anfragen von außen auf Port X -> weiterleiten an internes Gerät Y auf Port Z
- Beispiel: Internet auf öffentliche IP Port 443 -> Router leitet weiter an Server 192.168.1.50 Port 443
- Sicherheit: Offene Ports werden im Internet innerhalb von Minuten von Bots gescannt -> niemals Proxmox (:8006), PBS (:8007) oder ungesichertes SSH direkt freigeben
- Haken in DE: Bei CGNAT / DS-Lite (keine eigene öffentliche IPv4) funktioniert klassisches IPv4-Port-Forwarding oft gar nicht

## DynDNS (Dynamisches DNS)
- Problem: Die öffentliche IP eures Routers ändert sich regelmäßig (z. B. nach Neustart oder Zwangstrennung)
- Lösung: Router (z. B. FritzBox) oder ein kleines Skript meldet jede neue IP automatisch an einen DynDNS-Anbieter (z. B. DuckDNS, MyFRITZ, Cloudflare)
- Ergebnis: Euer Heimnetz bleibt immer unter demselben Namen erreichbar (z. B. mein-homelab.duckdns.org), auch wenn sich die IP ändert

## Port Forwarding + DynDNS vs Tailscale
- Nur für euch selbst / kleine Gruppe: [[Tailscale Installieren]] nutzen (sicherer, keine offenen Ports, funktioniert auch mit CGNAT)
- Für wirklich öffentliche Dienste (Freunde ohne VPN, Webseite): Port Forwarding + DynDNS (am besten hinter einem Reverse Proxy mit HTTPS) oder Cloudflare Tunnel
