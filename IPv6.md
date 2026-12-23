---
up: "[[Netzwerk]]"
aliases:
  - IPv6 Grundlagen
tags:
next: "[[Offsite Backup]]"
---
## Warum IPv6
- IPv4 hat nur ca. 4,3 Milliarden Adressen und ist seit Jahren voll (siehe [[IP Addressen]])
- IPv6 nutzt 128 Bit statt 32 Bit -> genug Adressen für mehrere Milliarden IPs pro Sandkorn auf der Erde
- Schreibweise: 8 Blöcke in Hexadezimal mit Doppelpunkten, z. B. 2001:db8::1 (führende Nullen darf man weglassen, einen Block aus Nullen mit :: abkürzen)

## Wichtige Adresstypen
| Typ | Präfix | Bedeutung |
| --- | --- | --- |
| Global Unicast (GUA) | 2000::/3 | Weltweit öffentliche Adresse, jedes Gerät bekommt eine eigene |
| Link-Local | fe80::/10 | Gilt nur im direkten lokalen Netz (automatisch auf jeder Netzwerkkarte) |
| Unique Local (ULA) | fd00::/8 | Privates Heimnetz (ähnlich wie 192.168.x.x bei IPv4) |

## Unterschied fürs Homelab
- Kein NAT mehr nötig: Jedes Gerät im Heimnetz kann direkt eine eigene öffentliche IPv6 bekommen (trotz CGNAT / DS-Lite bei IPv4)
- Sicherheit übernimmt die Firewall im Router: Standardmäßig ist alles Eingehende blockiert, nur Ausgehendes erlaubt (für Dienste gibt man statt Port-Forwarding eine Firewall-Freigabe fürs Gerät frei)
- Typisches Heimnetz-Subnetz ist immer /64 (statt /24 bei IPv4)
- Praxis-Tipp: Am Anfang reicht IPv4 + [[Tailscale Installieren]] völlig aus – IPv6 könnt ihr später in Ruhe ergänzen

## Täglich wechselnde IPv6-Adressen (Präfix-Wechsel)
- Problem: Viele deutsche Anbieter (z. B. Telekom, 1&1) vergeben täglich oder nach Router-Neustart ein neues IPv6-Präfix (vorderer Teil der Adresse) -> die öffentliche IPv6 eures Servers ändert sich mit
- Zusätzlich wechseln Privacy Extensions regelmäßig den hinteren Teil (Interface-ID)
- So geht ihr damit um:
	- Am einfachsten für eigenen Zugriff: [[Tailscale Installieren]] nutzen – die Tailscale-Adresse bleibt immer gleich, egal was der Anbieter wechselt
	- Wenn ein Dienst direkt über IPv6 erreichbar sein soll:
		- DynDNS (AAAA-Record) direkt auf dem Server laufen lassen (z. B. ddclient oder Cloudflare-Skript), weil bei IPv6 jedes Gerät seine eigene öffentliche Adresse hat (Router kennt sonst nur sein eigenes Präfix)
		- Bei FritzBox: Firewall-Freigaben merken sich automatisch die hintere Interface-ID und passen das Präfix selbst an
		- Auf Servern Privacy Extensions deaktivieren oder feste Interface-ID nutzen, damit der hintere Teil stabil bleibt
	- Für feste interne Verbindungen im Heimnetz: ULA (fd00::/8) oder einfach lokales IPv4 nutzen
