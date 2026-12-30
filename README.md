# Plateforme de cybersécurité hospitalière – résilience face aux ransomwares

PFE ECE Paris – Groupe 5 (Turki Hufais, Martin Legrosdidier, Dieuveille Moundzeo Repho).

Plateforme qui surveille l'infrastructure d'un hôpital (Windows/Linux), détecte les menaces
dont les ransomwares, réagit (isolation, blocage IP, désactivation de compte, avec accord d'un
administrateur pour les actions sensibles) et garantit la reprise via des sauvegardes isolées
(Proxmox Backup Server).

## Organisation du dépôt

| Dossier | Rôle |
|---|---|
| `agent/` | Agent de sécurité Windows/Linux (Python/PowerShell) |
| `backend/` | Serveur central : `monitoring/`, `vuln_mgmt/`, `rules_engine/`, `hardening/`, `incident_mgmt/`, `response_engine/` |
| `dashboard/` | Interface d'administration React |
| `infra/` | VMs, réseau du laboratoire, scripts d'installation |
| `docs/` | Planning (Gantt GanttProject) et documentation |

## Suivi du projet

Les tâches sont suivies dans Jira (projet PPC). Mets la clé du ticket dans le nom de branche et
dans les messages de commit, par exemple `PPC-29-backend-db` ou `PPC-29 : schéma PostgreSQL`,
pour que le ticket affiche automatiquement les commits liés.

## Règles de travail

- Pas de commit direct sur `main` : une branche par ticket, puis une pull request relue par un autre membre.
- Aucun secret dans le dépôt (voir `.gitignore`).
- Les images de VM ne sont pas versionnées (voir `infra/README.md`).
