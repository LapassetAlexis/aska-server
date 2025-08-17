# Serveur dédié ASKA avec Docker

Ce dépôt fournit un conteneur Docker pour héberger un serveur dédié ASKA (Windows) sous Linux grâce à Wine. Les fichiers inclus sont :
- **Dockerfile** : image Ubuntu + Wine + SteamCMD.
- **start.sh** : script de lancement (mise à jour et exécution du serveur).
- **docker-compose.yml** : configuration de service avec mappage des ports.
- **README.md** : documentation (ce fichier).

## Prérequis

- Docker (et Docker Compose / Portainer) installés sur la machine hôte.
- Un **Steam Game Server Login Token (GSLT)** pour ASKA (AppID 1898300). Obtenez-le depuis [steamcommunity.com/dev/managegameservers](https://steamcommunity.com/dev/managegameservers) et notez-le pour la suite.

## Déploiement

1. Clonez ce dépôt sur votre machine :  
   ```bash
   git clone https://exemple.com/aska-docker.git
   cd aska-docker
