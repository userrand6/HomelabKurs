---
up: "[[Proxmox]]"
aliases:
  - PVE Basics
  - Virtualisierung
  - VM vs LXC
tags:
next: "[[321 Backup Strategie]]"
---
## Was ist Virtualisierung

- Ein physischer Server teilt seine Hardware (CPU, RAM, Speicher) auf mehrere virtuelle Computer auf
- Hypervisor (hier Proxmox PVE): die Schicht zwischen Hardware und den virtuellen Maschinen
- Warum im Homelab?
  - Dienste sauber trennen (geht einer kaputt, laufen die anderen weiter)
  - Einfach testen, zurückrollen und auf neue Hardware umziehen
  - Hardware besser auslasten statt für alles einen eigenen PC
  - Insbesondere Proxmox: Einfache inkrementelle BAckups
- VM vs Container (LXC)
  - VM: eigenes Betriebssystem, stärker isoliert, etwas mehr Overhead (im Kurs nutzen wir hauptsächlich VMs + Docker)
  - LXC: teilt sich den Linux-Kernel mit dem Host, extrem leichtgewichtig

## PVE Basics

- UI Aufbau:
  - Links: Datacenter -> Node (euer Server) -> VMs / Container / Storage
  - Mitte: Einstellungen, Konsole, Backups, Hardware für das ausgewählte Element
  - Unten: Task-Log (zeigt was gerade läuft und Fehlermeldungen)
- Storage:
  - local: ISOs, Templates, Backups
  - local-zfs: Festplatten der VMs
- Konsole / Shell:
  - Direkt im Browser auf den Host oder einzelne VMs zugreifen (kein SSH nötig für den Anfang)
- Snapshots:
  - Momentaufnahme einer VM (Zustand + ggf. RAM) -> in Sekunden zurücksetzbar
  - Ideal vor Updates oder Experimenten
  - Achtung: Kein Backup! Wenn die SSD stirbt, sind auch die Snapshots weg
  - Nicht ewig viele alte Snapshots liegen lassen (kostet Speicher)
- Wichtige Einstellungen:
  - Start at boot aktivieren bei wichtigen VMs (z. B. PBS, Docker-VM)
  - QEMU Guest Agent aktivieren (besseres Shutdown + IP-Anzeige in der UI)
  - Ressourcen nicht blind übertreiben (RAM wird belegt, CPU-Kerne können geteilt werden)
  - Non-Subscription Repo aktivieren & regelmäßig updaten
