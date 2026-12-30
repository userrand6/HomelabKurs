---
up: "[[Kursleiter ToDo]]"
aliases:
  - Nested PVE
  - Teilnehmer VMs
  - PVE Template
tags:
  - orga
---

## 1. Nested Virtualization auf dem Host-PVE prüfen
Auf deinem großen Host-PVE prüfen ob Nested KVM aktiv ist:
```bash
# Intel (erwartet: Y oder 1)
cat /sys/module/kvm_intel/parameters/nested

# AMD (erwartet: 1)
cat /sys/module/kvm_amd/parameters/nested
```
Falls N oder 0, dauerhaft aktivieren und Host neu starten:
```bash
# Intel:
echo "options kvm-intel nested=Y" > /etc/modprobe.d/kvm-intel.conf

# AMD:
echo "options kvm-amd nested=1" > /etc/modprobe.d/kvm-amd.conf
```

## 2. Netzwerk Phase A: Prep-Config (offen während du das Template baust)
Während du das Template vorbereitest, soll die VM noch normalen Zugriff aufs Heimnetz haben (z. B. um ISOs vom NAS / Host-PVE zu kopieren). In /etc/network/interfaces auf dem Host-PVE ergänzen:
```text
auto vmbr1
iface vmbr1 inet static
    address 10.99.0.1/24
    bridge-ports none
    bridge-stp off
    bridge-fd 0

    post-up   echo 1 > /proc/sys/net/ipv4/ip_forward
    post-up   iptables -t nat -A POSTROUTING -s 10.99.0.0/24 -o vmbr0 -j MASQUERADE
    post-down iptables -t nat -D POSTROUTING -s 10.99.0.0/24 -o vmbr0 -j MASQUERADE
```
Aktivieren mit:
```bash
ifreload -a
```
Tipps für die Prep-Phase:
- Falls dein Heimnetz-Interface nicht vmbr0 heißt, oben -o vmbr0 entsprechend anpassen
- Um die Web-UI der Nested-PVE-VM (10.99.0.250:8006) bequem am eigenen Laptop zu öffnen, kurz per SSH-Tunnel über den Host-PVE verbinden:
```bash
ssh -L 8443:10.99.0.250:8006 root@HOST-PVE-IP
```
Danach im Browser https://localhost:8443 öffnen.

## 3. Eine Nested-PVE Template-VM aufsetzen
1. Auf dem Host-PVE eine neue VM erstellen (z. B. ID 9100, Name pve-nested-template):
	- OS: Proxmox VE ISO
	- System: Q35, OVMF (UEFI) oder SeaBIOS, QEMU Agent aktivieren
	- Disk: 60 GB (mit Discard aktivieren, belegt als Thin-Clone real nur ~10-15 GB)
	- CPU: 4 Cores, Typ unbedingt host (sonst kein Nested KVM!)
	- RAM: 8192 MB (8 GB reicht locker für PVE + PBS + Docker)
	- Network: Bridge vmbr1, Firewall AUS lassen (sonst blockt der MAC-Filter innere VMs!)
2. Proxmox VE in der VM installieren:
	- Dateisystem: ext4 (LVM-Thin) statt ZFS nehmen (vermeidet langsames ZFS-auf-ZFS und doppelten RAM-Verbrauch)
	- Hostname: pve.home.arpa (bleibt bei allen Klonen gleich – PVE-Hostnamen nachträglich ändern macht nur Ärger, und jeder nutzt ohnehin sein eigenes Tailnet)
	- Netzwerk: IP 10.99.0.250/24, Gateway 10.99.0.1, DNS 1.1.1.1
	- root/ pw 
3. Nach dem Reboot in der Nested-PVE-VM (als root):
	- Non-Subscription Repo aktivieren & updaten (apt update && apt dist-upgrade -y)
	- QEMU Guest Agent und Tailscale installieren + IP-Forwarding einschalten (noch NICHT bei Tailscale einloggen!):
```bash
apt install -y qemu-guest-agent
curl -fsSL https://tailscale.com/install.sh | sh
echo 'net.ipv4.ip_forward = 1' >> /etc/sysctl.d/99-tailscale.conf && sysctl -p /etc/sysctl.d/99-tailscale.conf
```
	- PVE-9-Wichtig (NIC-Pinning entfernen): PVE 9 pinnt nic0 an die MAC-Adresse -> bei Klonen ändert sich die MAC, deshalb /etc/systemd/network/*nic0*.link löschen und in /etc/network/interfaces ens18 statt nic0 eintragen (jeder Klon bekommt denselben virtuellen PCI-Slot ens18)
	- Zeitsparer: PBS ISO in /var/lib/vz/template/iso/ und debian-13-genericcloud-amd64.qcow2 in /root/ vorab ablegen -> jeder Klon hat alles sofort lokal!

## 4. Bootstrap-Skript ins Template legen
In der Nested-PVE-VM anlegen (setzt IP, regeneriert SSH-Keys + PVE-Zertifikate und startet Tailscale):
```bash
cat << 'EOF' > /root/init-student.sh
#!/bin/bash
set -e
NR="$1"
if [ -z "$NR" ]; then
  echo "Nutzung: /root/init-student.sh <TEILNEHMER-NR 1..19>"
  exit 1
fi
NEW_IP="10.99.0.$((100 + NR))"

sed -i "s/10\.99\.0\.250/${NEW_IP}/g" /etc/network/interfaces /etc/hosts
rm -f /etc/ssh/ssh_host_*
dpkg-reconfigure -f noninteractive openssh-server
ifreload -a
pvecm updatecerts -f

echo "Tailscale verbinden (Login-Link im Browser des Teilnehmers öffnen):"
tailscale up --advertise-routes=10.99.0.0/24
echo "Fertig! PVE IP: ${NEW_IP} (PBS z.B. 10.99.0.$((120 + NR)), Docker z.B. 10.99.0.$((140 + NR)))"
EOF
chmod +x /root/init-student.sh
```

## 5. Was passiert mit den UUIDs beim Klonen?
- Hardware / SMBIOS UUID & MAC-Adresse: generiert Proxmox beim Klonen (qm clone / UI Clone) automatisch neu -> kein Handlungsbedarf
- Linux machine-id (/etc/machine-id): muss vor dem Konvertieren zum Template geleert werden (0 Bytes, NICHT löschen!), dann erzeugt systemd beim ersten Boot jedes Klons automatisch eine neue eindeutige UUID
- Tailscale Node-ID (/var/lib/tailscale/*): muss vor dem Template leer sein, sonst teilen sich Klone dieselbe Tailscale-Identität
- SSH-Host-Keys & PVE-Zertifikate: werden pro Klon automatisch durch /root/init-student.sh neu generiert
- Dateisystem- / LVM-UUIDs: bleiben identisch, sind aber komplett unkritisch weil jeder Klon eine isolierte VM mit eigener virtueller Platte ist

## 6. Template bereinigen, konvertieren & klonen
In der Nested-PVE-VM direkt vor dem Abschalten ausführen:
```bash
truncate -s 0 /etc/machine-id
rm -f /var/lib/dbus/machine-id
rm -rf /var/lib/tailscale/*
rm -f /etc/ssh/ssh_host_*
history -c
poweroff
```
Danach auf dem Host-PVE:
1. Rechtsklick auf VM 9100 -> Convert to template
2. Pro Teilnehmer ohne Hardware: Rechtsklick -> Clone -> Mode: Linked Clone (dauert 1 Sekunde auf ZFS / LVM-Thin), Name z. B. pve-teilnehmer-1
3. Am Kurstag pro Klon kurz die Konsole auf dem Host-PVE öffnen und starten:
```bash
/root/init-student.sh 1
```
4. Teilnehmer öffnet den Tailscale-Link, gibt Route 10.99.0.0/24 im eigenen Admin-Panel frei -> fertig, ab da arbeitet der Teilnehmer komplett autark über sein eigenes Tailnet (IP-Schema: PVE .101-.113, PBS .121-.133, Docker .141-.153)

## 7. Netzwerk Phase B: Auf isolierten Kursbetrieb umschalten (VOR Kursstart!)
Sobald das Template fertig ist, den vmbr1-Block in /etc/network/interfaces auf dem Host-PVE durch die gesperrte Version ersetzen (IPv6 bleibt auf vmbr1 aus -> kein IPv6-Weg ins Heimnetz):
```text
auto vmbr1
iface vmbr1 inet static
    address 10.99.0.1/24
    bridge-ports none
    bridge-stp off
    bridge-fd 0

    post-up   echo 1 > /proc/sys/net/ipv4/ip_forward
    post-up   iptables -t nat -A POSTROUTING -s 10.99.0.0/24 -o vmbr0 -j MASQUERADE

    # Zugriff auf den Host-PVE selbst (8006, 22, ...) blockieren
    post-up   iptables -A INPUT -i vmbr1 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    post-up   iptables -A INPUT -i vmbr1 -j DROP

    # Zugriff auf Heimnetz (RFC1918) UND dein eigenes Host-Tailnet (100.64.0.0/10) blockieren
    post-up   iptables -I FORWARD -i vmbr1 -d 192.168.0.0/16 -j DROP
    post-up   iptables -I FORWARD -i vmbr1 -d 172.16.0.0/12 -j DROP
    post-up   iptables -I FORWARD -i vmbr1 -d 10.0.0.0/8 -j DROP
    post-up   iptables -I FORWARD -i vmbr1 -d 100.64.0.0/10 -j DROP

    post-down iptables -t nat -D POSTROUTING -s 10.99.0.0/24 -o vmbr0 -j MASQUERADE
    post-down iptables -D INPUT -i vmbr1 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT
    post-down iptables -D INPUT -i vmbr1 -j DROP
    post-down iptables -D FORWARD -i vmbr1 -d 192.168.0.0/16 -j DROP
    post-down iptables -D FORWARD -i vmbr1 -d 172.16.0.0/12 -j DROP
    post-down iptables -D FORWARD -i vmbr1 -d 10.0.0.0/8 -j DROP
    post-down iptables -D FORWARD -i vmbr1 -d 100.64.0.0/10 -j DROP
```
Wichtig: Zum Umschalten vmbr1 wirklich einmal neu starten (ifreload -a allein führt geänderte post-up-Regeln oft NICHT neu aus! Vorher laufende Test-VMs auf vmbr1 kurz stoppen oder Host-PVE neu starten):
```bash
ifdown vmbr1 && ifup vmbr1
iptables -L FORWARD -n -v
iptables -L INPUT -n -v
```
Isolationstest aus einem gestarteten Klon heraus (Pflicht vor Kursstart!):
- ping 1.1.1.1 -> muss funktionieren (Internet + Tailscale klappen)
- ping auf Heim-Router, Host-PVE und dein eigenes Tailnet -> muss geblockt werden / Timeouts werfen
- Optional: Sollen Teilnehmer auch voneinander getrennt sein, statt einer gemeinsamen vmbr1 pro Teilnehmer eine eigene Bridge (vmbr10, vmbr11, ...) anlegen

## 8. Nach der Aka aufräumen
- Teilnehmer an Tag 4 im eigenen Nested PVE tailscale logout ausführen lassen (und den Kurs-Node im eigenen Tailscale Admin-Panel löschen)
- Danach auf deinem Host-PVE einfach alle Linked Clones + Template löschen
