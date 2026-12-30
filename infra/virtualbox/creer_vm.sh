#!/usr/bin/env bash
# Crée une VM Ubuntu dans VirtualBox (labo PFE). Reproductible : tout le monde obtient la même VM.
# Usage : bash creer_vm.sh <nom> <chemin_iso> [ram_mo] [cpus] [disque_mo] [reseau_interne]
# Exemple : bash creer_vm.sh Serveur ~/ISO/ubuntu-26.04.1-desktop-amd64.iso 4096 2 40960 admin-net
set -euo pipefail

NOM="${1:?nom de la VM}"
ISO="${2:?chemin de la ISO}"
RAM="${3:-4096}"
CPUS="${4:-2}"
DISQUE="${5:-40960}"
RESEAU="${6:-admin-net}"

[ -f "$ISO" ] || { echo "ISO introuvable : $ISO"; exit 1; }
VBoxManage list vms | grep -q "^\"$NOM\" " && { echo "La VM '$NOM' existe déjà"; exit 1; }

DOSSIER="$(VBoxManage list systemproperties | sed -n 's/^Default machine folder: *//p')/$NOM"

VBoxManage createvm --name "$NOM" --ostype Ubuntu_64 --register
VBoxManage modifyvm "$NOM" --memory "$RAM" --cpus "$CPUS" --vram 32 --graphicscontroller vboxsvga \
  --ioapic on --boot1 dvd --boot2 disk --boot3 none --boot4 none \
  --nic1 nat \
  --nic2 intnet --intnet2 "$RESEAU" \
  --clipboard-mode disabled --draganddrop disabled
VBoxManage createmedium disk --filename "$DOSSIER/$NOM.vdi" --size "$DISQUE" --variant Standard
VBoxManage storagectl "$NOM" --name SATA --add sata --controller IntelAhci
VBoxManage storageattach "$NOM" --storagectl SATA --port 0 --device 0 --type hdd --medium "$DOSSIER/$NOM.vdi"
VBoxManage storageattach "$NOM" --storagectl SATA --port 1 --device 0 --type dvddrive --medium "$ISO"

echo "VM '$NOM' créée : ${RAM} Mo, ${CPUS} vCPU, disque ${DISQUE} Mo, réseau interne '$RESEAU'."
