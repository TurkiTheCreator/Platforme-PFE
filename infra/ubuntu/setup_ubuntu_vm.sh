#!/usr/bin/env bash
# Configuration de base de la VM Ubuntu du labo PFE (PPC-15).
# Usage : sudo bash setup_ubuntu_vm.sh [nom-de-machine]
# Ne modifie PAS l'IP (à faire via netplan selon votre réseau) ni la config SSH.
set -euo pipefail

[ "$(id -u)" -eq 0 ] || { echo "Lancer avec sudo"; exit 1; }
export DEBIAN_FRONTEND=noninteractive

HOSTNAME_NEW="${1:-}"
[ -n "$HOSTNAME_NEW" ] && hostnamectl set-hostname "$HOSTNAME_NEW"

echo "== 1/4 Mises à jour et outils de base =="
apt-get update
apt-get -y upgrade
apt-get -y install openssh-server ufw curl wget git vim htop net-tools \
    rsyslog auditd qemu-guest-agent ca-certificates gnupg

echo "== 2/4 Pare-feu (SSH autorisé, tout le reste entrant bloqué) =="
ufw default deny incoming
ufw default allow outgoing
ufw allow OpenSSH
ufw --force enable

echo "== 3/4 Pile de développement (Docker, PostgreSQL, Python) =="
apt-get -y install docker.io docker-compose-v2 postgresql python3 python3-venv python3-pip
systemctl enable --now docker postgresql ssh qemu-guest-agent auditd rsyslog

echo "== 3b Suricata (IDS) =="
apt-get -y install suricata jq
IFACE="$(ip route show default | awk '{print $5; exit}')"
if [ -n "$IFACE" ]; then
    sed -i "s/interface: eth0/interface: $IFACE/" /etc/suricata/suricata.yaml
fi
suricata-update || echo "suricata-update a échoué (pas d'internet ?) : à relancer plus tard"
systemctl enable --now suricata

echo "== 4/4 Récapitulatif =="
echo "Suricata  : $(suricata -V 2>/dev/null | head -1) (interface : ${IFACE:-?})"
echo "Hôte      : $(hostname)"
echo "Ubuntu    : $(lsb_release -ds)"
echo "IP        : $(hostname -I)"
echo "Docker    : $(docker --version)"
echo "PostgreSQL: $(psql --version)"
echo "Python    : $(python3 --version)"
ufw status verbose | head -5
echo
echo "Reste à faire : IP fixe (netplan), ajouter votre utilisateur au groupe docker,"
echo "puis PRENDRE UN SNAPSHOT 'base-propre' de la VM."
