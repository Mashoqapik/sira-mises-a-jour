# Mises à jour de Sira

Ce dépôt contient les dernières versions des paquets de Sira. Il est mis à jour
automatiquement à chaque changement : pas besoin de réinstaller Sira.

Un Sira installé vérifie les mises à jour toutes les heures. Pour le faire tout de suite,
dans la Console :

    sudo sira-mise-a-jour

Si votre Sira a été installé avant l'arrivée des mises à jour rapides, activez-les une fois :

    wget -qO- https://raw.githubusercontent.com/Mashoqapik/sira-mises-a-jour/main/installer.sh | sudo sh
