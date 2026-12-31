---
up: "[[Proxmox]]"
aliases:
  - VM erstellen
  - Neue VM
  - Create VM
tags:
---
## Vorbereitung: ISO laden
- Tipp: Für schnelle Debian-VMs haben wir das Template ([[VM Template Aufsetzen]]). Wenn ihr aber ein beliebiges anderes System (z. B. Ubuntu, Debian, TrueNAS oder einen Linux-Desktop) manuell per ISO installieren wollt, geht es komplett über die Proxmox Web-UI
- ISO bereitstellen: Links auf Storage local klicken -> ISO Images -> entweder Upload (Datei vom Laptop) oder Download from URL (im Kurs z. B. von http://10.0.2.10:8080/files/ – Link dort kopieren und einfügen)

## Create VM: Alle Tabs & Felder erklärt
Oben rechts auf Create VM klicken (der Haken Advanced unten rechts bleibt AUS – alle wichtigen Felder sind schon sichtbar).

### 1. General
- Node: euer Proxmox-Server (bei einem einzelnen Server schon vorausgewählt)
- VM ID: eindeutige Nummer für die VM (z. B. 100, 101, 102 – Proxmox schlägt automatisch die nächste freie vor)
- Name: sprechender Name ohne Leerzeichen oder Umlaute (z. B. ubuntu-test)
- Resource Pool: leer lassen (nur für größere Umgebungen mit mehreren Benutzern)

### 2. OS
- Use CD/DVD disc image file (iso): Standard – damit bootet die VM von eurer ISO wie von einer eingelegten DVD
- Storage: local (dort liegen eure ISO-Dateien)
- ISO image: die gewünschte ISO-Datei auswählen
- Guest OS -> Type: Linux (oder Microsoft Windows bei Windows-VMs)
- Guest OS -> Version: bei Linux auf 6.x - 2.6 Kernel lassen (bei Windows die passende Version wählen)

### 3. System
- Graphic card: Default reicht für Konsole und einfache Oberflächen (bei Linux-Desktops optional VirtIO-GPU)
- Machine: i440fx (Standard, funktioniert fast immer) oder q35 (moderner, gut für UEFI und PCIe-Passthrough)
- BIOS: SeaBIOS (klassisch, unkompliziert) oder OVMF (UEFI) – bei OVMF muss Add EFI Disk aktiv sein (Storage local-zfs / local-lvm wählen) und für Linux am besten Pre-Enroll keys abwählen (sonst blockt Secure Boot manchmal)
- SCSI Controller: VirtIO SCSI single (Standard – schnell und modern)
- Qemu Agent: unbedingt anhaken (ermöglicht sauberes Herunterfahren aus Proxmox und zeigt die IP der VM in der UI an)
- Add TPM: nur für Windows 11 nötig (bei Linux aus lassen)

### 4. Disks
- Bus/Device: SCSI (Standard, schnellster Modus zusammen mit VirtIO SCSI)
- Storage: local-zfs bzw. local-lvm auswählen (niemals local!)
- Disk size (GiB): Größe der virtuellen Festplatte (z. B. 32 GiB für eine normale Linux-VM – lässt sich später leicht vergrößern, aber schwer verkleinern)
- Cache: Default (No cache) lassen – sicherste Einstellung bei Stromausfall
- Discard: anhaken (gibt gelöschten Speicher aus der VM wieder an den Host / Thin-Provisioning frei)
- SSD emulation: anhaken wenn der Server eine SSD nutzt (sagt dem Gast-OS, dass es auf einer SSD läuft)
- IO thread: anhaken (Standard bei VirtIO SCSI single, bessere Festplatten-Leistung)

### 5. CPU
- Sockets: auf 1 lassen
- Cores: Anzahl CPU-Kerne für die VM (z. B. 2 für kleine Dienste, 4 für größere Apps – Kerne können zwischen VMs geteilt werden)
- Type: host auswählen (bei einem einzelnen Server die beste Wahl: reicht alle CPU-Funktionen 1:1 durch und ist am schnellsten)

### 6. Memory
- Memory (MiB): Arbeitsspeicher in MiB (1024 = 1 GB, 2048 = 2 GB, 4096 = 4 GB)
- Achtung: RAM nicht blind überbuchen – immer genug RAM für Proxmox selbst (inkl. ZFS) und die übrigen VMs frei lassen

### 7. Network
- Bridge: vmbr0 (Standard-Netzwerkbrücke ins Kurs- bzw. Heimnetz)
- VLAN Tag: leer lassen (nur nötig, wenn ihr zuhause VLANs eingerichtet habt)
- Model: VirtIO (paravirtualized) lassen (schnellster und sparsamster virtueller Netzwerkadapter)
- Firewall: kann angehakt bleiben (greift erst, wenn ihr in Proxmox tatsächlich Firewall-Regeln anlegt)

### 8. Confirm
- Alle Einstellungen noch einmal kurz überfliegen
- Start after created: anhaken, damit die VM nach dem Klick auf Finish direkt bootet

## Nach der Installation (wichtige Handgriffe in der UI)
1. VM links auswählen -> Console öffnen und das System wie an einem normalen PC durchinstallieren
2. In der fertigen VM den QEMU Guest Agent installieren (bei Debian / Ubuntu: sudo apt install qemu-guest-agent), damit Proxmox sauber herunterfahren und die IP anzeigen kann
3. ISO auswerfen: VM -> Hardware -> CD/DVD Drive -> Edit -> Do not use any media (sonst bootet die VM ggf. wieder in den Installer)
4. Autostart aktivieren (bei wichtigen VMs): VM -> Options -> Start at boot -> Edit -> anhaken
5. VM-Name, IP und Zweck in [[Mein Homelab]] eintragen und prüfen, dass die VM im Backup-Job ([[PBS Erstes Backup]]) enthalten ist
