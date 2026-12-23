#!/bin/sh
# Active les mises à jour rapides sur un Sira installé avant leur arrivée.
# Dans la Console de Sira :
#   wget -qO- https://raw.githubusercontent.com/Mashoqapik/sira-mises-a-jour/main/installer.sh | sudo sh
set -e
DEPOT=https://raw.githubusercontent.com/Mashoqapik/sira-mises-a-jour/main
if [ "$(id -u)" -ne 0 ]; then
    echo "Lancez cette commande avec sudo." >&2
    exit 1
fi
telecharger() { wget -qO "$2" "$1" 2>/dev/null || curl -fsSL -o "$2" "$1"; }

telecharger "$DEPOT/cle.gpg" /usr/share/keyrings/sira-archive-keyring.gpg
chmod 644 /usr/share/keyrings/sira-archive-keyring.gpg
cat > /etc/apt/sources.list.d/sira.sources <<SOURCES
# Mises à jour rapides de Sira (paquets sira-*), publiées à chaque changement.
Types: deb
URIs: $DEPOT/
Suites: ./
Signed-By: /usr/share/keyrings/sira-archive-keyring.gpg
SOURCES

export DEBIAN_FRONTEND=noninteractive
apt-get update -o Dir::Etc::sourcelist=/etc/apt/sources.list.d/sira.sources -o Dir::Etc::sourceparts=- -o APT::Get::List-Cleanup=0 -qq
# La nouvelle version de sira-base apporte la commande sira-mise-a-jour et la vérification horaire.
apt-get install -y -qq -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confnew sira-base
systemctl enable --now sira-mise-a-jour.timer >/dev/null 2>&1 || true
/usr/bin/sira-mise-a-jour
echo "Mises à jour rapides activées : Sira se met maintenant à jour tout seul."
