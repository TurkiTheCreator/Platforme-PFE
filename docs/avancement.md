# Avancement du projet

Résumé de ce qui a été fait sur la partie infrastructure (VMs + réseau) du PFE.

## VMs

On a 3 VMs sous VirtualBox, qui correspondent aux rôles du cahier des charges :

- **Serveur** (Ubuntu Server 24.04.5) : le serveur central. Docker, PostgreSQL, Python et
  Suricata sont installés et actifs. Le pare-feu (ufw) est activé et ne laisse passer que SSH.
- **Linux-Supervise** (Ubuntu Server 24.04.5) : une machine Linux supervisée, volontairement
  légère. Pour l'instant elle n'a que SSH, l'agent de sécurité n'est pas encore installé dessus
  (ticket PPC-31).
- **Windows-Supervise** (Windows 11) : la machine Windows supervisée, importée depuis une image
  prête à l'emploi. Sysmon tourne dessus.

## Réseau

Les 3 VMs sont reliées sur un réseau interne VirtualBox isolé (`admin-net`), avec des IP fixes :

| VM | IP |
|---|---|
| Serveur | 10.10.10.10 |
| Linux-Supervise | 10.10.10.20 |
| Windows-Supervise | 10.10.10.30 |

La config réseau est dans `infra/ubuntu/`. On a testé le ping entre les 3 machines, ça passe
dans les deux sens.

Un snapshot "base-propre" a été pris sur chaque VM une fois le réseau validé, pour pouvoir
repartir d'un état propre si besoin.

## Dépôt GitHub

Le dépôt [Platforme-PFE](https://github.com/TurkiTheCreator/Platforme-PFE) contient les scripts
d'infra (création des VMs, installation, config réseau), le cahier des charges, et les dossiers
pour le code à venir (`agent/`, `backend/`, `dashboard/`). Les images de VM (.iso, .ova) ne sont
pas dans le dépôt, elles sont trop lourdes pour Git.

## Suite

- Exporter les 3 VMs en `.ova` et les partager avec l'équipe
- Installer l'agent de sécurité sur Linux-Supervise
- Commencer le backend (API + base de données)
- Règles de pare-feu entre les zones réseau
