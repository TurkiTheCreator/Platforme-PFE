# Infrastructure et VMs

Ce dossier décrit comment reconstruire le laboratoire. **Les images de VM (ISO, .ova, .vdi) ne sont
pas dans Git** : elles se partagent à part, avec leur somme `sha256`.

| Dossier | Contenu |
|---|---|
| `virtualbox/creer_vm.sh` | Crée une VM Ubuntu avec les mêmes réglages pour tout le monde |
| `ubuntu/setup_ubuntu_vm.sh` | À lancer dans la VM : mises à jour, pare-feu, Docker, PostgreSQL, Python, Suricata |
| `ubuntu/preparer_export_vm.sh` | À lancer dans la VM avant l'export : nettoyage puis extinction |
| `docs/plan_reseau.md` | Zones réseau et flux autorisés |

## VM « Serveur » (serveur central)

1. Crée la VM : `bash infra/virtualbox/creer_vm.sh Serveur <chemin_iso> 4096 2 40960 admin-net`
2. Installe Ubuntu, puis dans la VM : `sudo bash setup_ubuntu_vm.sh soc-server`
3. IP fixe sur `admin-net` (PPC-20) : dans la VM,
   `sudo cp 01-admin-net.yaml /etc/netplan/01-admin-net.yaml && sudo chmod 600 /etc/netplan/01-admin-net.yaml && sudo netplan apply`,
   puis vérifier avec `ip -4 addr show enp0s8` (doit afficher `10.10.10.10/24`).
4. Fais un snapshot `base-propre`.
4. Avant l'export : `sudo bash preparer_export_vm.sh`, puis sur l'hôte :
   `VBoxManage export "Serveur" --output Serveur.ova --ovf20 --manifest` et `sha256sum Serveur.ova`.

## VM « Linux-Supervise » (machine Linux supervisée, agent de sécurité)

1. Crée la VM : `bash infra/virtualbox/creer_vm.sh Linux-Supervise <chemin_iso> 2048 1 20480 admin-net`
2. Installe Ubuntu Server (noter le login/mot de passe !).
3. IP fixe sur `admin-net` (PPC-20) : dans la VM,
   `sudo cp 02-admin-net-linux-supervise.yaml /etc/netplan/01-admin-net.yaml && sudo chmod 600 /etc/netplan/01-admin-net.yaml && sudo netplan apply`,
   puis vérifier avec `ip -4 addr show enp0s8` (doit afficher `10.10.10.20/24`).
4. Pas de Docker/PostgreSQL/Suricata ici (c'est le rôle de « Serveur ») : juste `openssh-server`,
   et plus tard l'agent de sécurité (PPC-31) qui remonte vers le serveur central.
5. Fais un snapshot `base-propre` une fois l'agent installé.

## VM « Windows-Supervise » (machine Windows supervisée)

Importée depuis une appliance `.ova` prête à l'emploi (pas d'installation depuis une ISO) :
`VBoxManage import WIN11-CLIENT.ova --vsys 0 --vmname "Windows-Supervise" --memory 4096 --cpus 2`,
puis ajout de la 2e carte réseau `admin-net` : `VBoxManage modifyvm "Windows-Supervise" --nic2 intnet --intnet2 admin-net --nictype2 82540EM`.
IP fixe `10.10.10.30/24` à configurer à l'intérieur (PPC-20), encore à faire.

## Règles

- Aucun mot de passe, clé ou token dans les scripts ni dans le dépôt (utiliser un fichier `.env` local, ignoré par Git).
- Une modification de la configuration d'une VM = une modification de ces scripts, pour que l'équipe reste synchronisée.
