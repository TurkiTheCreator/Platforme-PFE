# Agent de sécurité

Squelette de l'agent (PPC-58). Pour l'instant : config + logging, pas encore de collecte ni d'envoi réseau.

## Lancer

```
pip install -r requirements.txt
cp config.example.yaml config.yaml
# adapter config.yaml (URL du serveur, token, chemin du log)
python3 main.py config.yaml
```

## Structure

- `main.py` : point d'entrée, boucle principale.
- `core/config.py` : lecture de `config.yaml`.
- `core/logging_setup.py` : logging fichier + console.
- `collectors/` : à venir (Linux : journalctl/auditd, Windows : Sysmon).
