---
up: "[[Proxmox]]"
tags:
next: "[[SSH]]"
---
## Warum ein VM Template
- Statt jedes Mal Debian per ISO durchzuklicken, klonen wir fertige VMs in 10 Sekunden
- Cloud-Init setzt beim ersten Start automatisch User, Passwort/SSH-Key, IP und installiert Grundpakete

## Template auf dem PVE erstellen
In der PVE-Shell als root ausführen:

### 1. Cloud-Image laden
(Im Kurs ggf. schon lokal vorhanden)
```bash
cd /root
wget https://cloud.debian.org/images/cloud/trixie/latest/debian-13-genericcloud-amd64.qcow2
```

### 2. Snippets aktivieren & Cloud-Init-Config anlegen
```bash
pvesm set local --content backup,iso,vztmpl,snippets
mkdir -p /var/lib/vz/snippets

cat << 'EOF' > /var/lib/vz/snippets/deb13-cloudinit-config.yaml
#cloud-config
package_update: true
packages:
  - qemu-guest-agent
  - git
  - curl
  - zsh
  - unattended-upgrades
runcmd:
  - [systemctl, enable, --now, qemu-guest-agent]
  # Optional Docker direkt mitinstallieren:
  # - [sh, -c, "curl -fsSL https://get.docker.com | sh"]
EOF
```

### 3. VM anlegen und in Template umwandeln
```bash
qm create 9004 --name debian13-cloudinit --net0 virtio,bridge=vmbr0 --scsihw virtio-scsi-single --machine q35
qm set 9004 --scsi0 local-zfs:0,discard=on,ssd=1,import-from=/root/debian-13-genericcloud-amd64.qcow2
qm disk resize 9004 scsi0 32G
qm set 9004 --boot order=scsi0
qm set 9004 --cpu host --cores 4 --memory 2048
qm set 9004 --bios ovmf --efidisk0 local-zfs:1,efitype=4m,pre-enrolled-keys=0
qm set 9004 --serial0 socket --vga serial0
qm set 9004 --ide2 local-zfs:cloudinit
qm set 9004 --ipconfig0 ip=dhcp
qm set 9004 --agent enabled=1
qm set 9004 --cicustom "vendor=local:snippets/deb13-cloudinit-config.yaml"
qm template 9004
```

## VM aus dem Template klonen
1. Rechtsklick auf 9004 (debian13-cloudinit) -> Clone -> Mode: Full Clone, Name vergeben
2. Bei der neuen VM unter Cloud-Init: User, Passwort (oder SSH-Key) und ggf. statische IP setzen -> Regenerate Image
3. VM starten (erster Boot dauert 1-2 Min, weil Cloud-Init Pakete installiert)
