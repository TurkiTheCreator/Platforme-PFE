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
| `docs/` | Cahier des charges et documentation |
