# Plan réseau du laboratoire

Source : cahier des charges, §3.10 et §4.3 – le réseau est découpé en zones séparées
(serveurs, postes de travail, administration, sauvegarde), protégé par un pare-feu qui
n'autorise que les flux nécessaires.

> **Les plages ci-dessous sont une proposition à valider en équipe** (ticket PPC-20).
> Dans VirtualBox, chaque zone correspond à un nom de « réseau interne » distinct.

| Zone | Réseau interne VirtualBox | Plage proposée | Machines |
|---|---|---|---|
| Administration | `admin-net` | 10.10.10.0/24 | Serveur central (dashboard, API, PostgreSQL), poste admin |
| Serveurs | `serveurs-net` | 10.10.20.0/24 | Serveurs Windows/Linux supervisés |
| Postes de travail | `postes-net` | 10.10.30.0/24 | Postes Windows/Linux supervisés |
| Sauvegarde | `backup-net` | 10.10.40.0/24 | Proxmox Backup Server (isolé) |

Les machines gardent une carte NAT (carte 1) pour accéder à internet pendant l'installation.

## Flux autorisés (à compléter avec le pare-feu, PPC-27)

| De | Vers | Flux | Pourquoi |
|---|---|---|---|
| Agents (serveurs, postes) | Serveur central | HTTPS/TLS | Envoi des données de supervision |
| Serveur central | Agents | HTTPS/TLS | Commandes de réponse (après validation admin) |
| Serveur central | Backup | API PBS (TLS) | Sauvegarde / restauration |
| Admin | Serveur central | HTTPS | Dashboard |
| Backup | tout le reste | **aucun** | Le serveur de sauvegarde n'initie rien : un pirate qui prend le contrôle du réseau ne peut pas effacer les sauvegardes |
