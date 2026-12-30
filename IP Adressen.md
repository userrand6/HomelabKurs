---
up: "[[Netzwerk]]"
aliases:
  - IP-Adressen
  - IPv4
  - Subnetz
  - NAT
  - DHCP
tags:
next: "[[Tailscale Installieren]]"
---
## Was ist eine IP-Adresse
- Adresse eines Geräts im Netzwerk (IPv4 = 4 Zahlen von 0 bis 255, z. B. 192.168.1.10)
- DHCP vs Statisch:
	- DHCP: Router vergibt automatisch eine IP (kann sich ändern -> blöd für Server)
	- Statisch: feste IP für Server (z. B. PVE, PBS), idealerweise außerhalb vom DHCP-Bereich oder im Router fest reserviert
- Gateway: IP eures Routers (der Ausgang ins Internet, oft .1)
- DNS: Telefonbuch des Internets (übersetzt z. B. google.com in eine IP)

## Private vs Öffentliche IP-Adressen
| Typ | Adressbereiche | Bedeutung |
| --- | --- | --- |
| Privat (Heimnetz / LAN) | 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16 | Nur im lokalen Netz gültig, direkt aus dem Internet nicht erreichbar, weltweit tausendfach doppelt vergeben |
| Öffentlich (Internet / WAN) | Alles andere (z. B. 84.112.45.12 oder 1.1.1.1) | Weltweit eindeutig, bekommt euer Router vom Internetanbieter |

## Was bedeutet /24 (Subnetz)
- Eine IPv4-Adresse hat 32 Bit (4 x 8 Bit)
- /24 heißt: die ersten 24 Bit (die ersten 3 Zahlen, z. B. 192.168.1.x) sind das Netzwerk, die letzte Zahl ist das einzelne Gerät
- Platz für 254 Geräte (.1 bis .254; .0 ist Netzadresse, .255 ist Broadcast)
- Geräte im selben /24 können direkt miteinander reden, alles andere geht über das Gateway

## NAT (Network Address Translation)
- Problem: IPv4-Adressen sind knapp -> ihr bekommt vom Anbieter meist nur eine öffentliche IP für den ganzen Haushalt
- Lösung: Der Router übersetzt alle privaten IPs nach außen auf seine eine öffentliche IP und merkt sich, welche Antwort zu welchem Gerät gehört
- Beispiel:
	- Dein Laptop (192.168.1.25) fragt google.com an
	- Router schickt die Anfrage mit seiner öffentlichen IP (z. B. 84.112.45.12) weiter
	- Antwort kommt an 84.112.45.12 zurück -> Router leitet sie wieder an 192.168.1.25 weiter
- Konsequenz fürs Homelab: Von außen kommt niemand einfach so an 192.168.1.x -> dafür brauchen wir später [[Tailscale Installieren]] oder [[Port forwarding und DynDNS]]

## Gut zu wissen
- Ports = Klingelschild: IP ist die Hausadresse, Port die Wohnungstür (z. B. :8006 PVE, :8007 PBS, :22 SSH, :80/:443 Web)
- 127.0.0.1 / localhost = immer das eigene Gerät (Falle: localhost:8006 am Laptop erreicht nicht den Server)
- IP-Kollision: zwei Geräte mit gleicher IP stören sich gegenseitig -> zuhause am saubersten über feste DHCP-Reservierung im Router

## Fun Facts
- IPv4 ist ausverkauft (~4,3 Mrd. Adressen) -> eine öffentliche IP kostet ~30-40 $, Apple (17.0.0.0/8) besitzt noch 16,7 Mio. IPs am Stück
- IPv6 hat genug Adressen für mehrere Milliarden IPs pro Sandkorn auf der Erde (mehr dazu in [[IPv6]])
