#!/usr/bin/env bash
# À lancer DANS la VM Ubuntu, juste avant l'export. Nettoie puis éteint la VM.
# Usage : sudo bash preparer_export_vm.sh
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "Lancer avec sudo"; exit 1; }

echo "== Nettoyage =="
apt-get -y autoremove --purge
apt-get clean
journalctl --rotate && journalctl --vacuum-time=1s
rm -rf /tmp/* /var/tmp/* 2>/dev/null || true
# Historique des commandes (peut contenir des mots de passe tapés par erreur)
find /root /home -maxdepth 2 -name ".bash_history" -exec truncate -s 0 {} \; 2>/dev/null || true
# Un identifiant unique par clone (régénéré au prochain démarrage)
truncate -s 0 /etc/machine-id

echo "== Libération de l'espace (rend l'export plus petit) =="
fstrim -av || true

echo
echo "Vérifie qu'AUCUN secret n'est resté dans la VM (clés SSH privées, tokens, mots de passe en clair)."
echo "Extinction dans 10 secondes (Ctrl+C pour annuler)..."
sleep 10
poweroff
