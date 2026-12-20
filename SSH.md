---
up: "[[Netzwerk]]"
tags:
next: "[[Docker installieren]]"
---
## Was ist SSH
- Verschlüsseltes Terminal über das Netzwerk (Port 22) – der Standard-Weg, um Linux-Server ohne Bildschirm zu bedienen
- Auf Mac, Linux und Windows (PowerShell) direkt eingebaut

## Verbinden
```bash
ssh user@IP-ADRESSE
```
- Beim ersten Verbinden den Fingerprint mit yes bestätigen

## SSH-Key erstellen (besser als Passwort)
- Private Key bleibt immer geheim auf eurem Laptop
- Public Key (.pub) kommt auf den Server bzw. in Proxmox unter Cloud-Init -> SSH public key

Key erzeugen (auf eurem Laptop):
```bash
ssh-keygen -t ed25519
```

Public Key anzeigen (zum Kopieren in Proxmox Cloud-Init):
```bash
cat ~/.ssh/id_ed25519.pub
```

Oder auf einen bereits laufenden Server kopieren (Mac/Linux):
```bash
ssh-copy-id user@IP-ADRESSE
```

## Kurzschreibweise (~/.ssh/config)
Damit ihr statt User und IP einfach ssh docker tippen könnt:
```
Host docker
  HostName 192.168.1.50
  User debian
```
