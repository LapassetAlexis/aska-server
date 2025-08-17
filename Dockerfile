FROM ubuntu:22.04

# Variables d'environnement (TZ défini via docker-compose)
ENV DEBIAN_FRONTEND=noninteractive

# Créer l'utilisateur steam et configurer l'horloge
RUN useradd -m steam \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime && echo $TZ > /etc/timezone

# Installer SteamCMD et Wine (ajout d'i386 pour SteamCMD et Wine 32 bits)
RUN dpkg --add-architecture i386 \
    && apt-get update \
    && apt-get install -y software-properties-common \
    && add-apt-repository multiverse \
    && apt-get update \
    && apt-get install -y steamcmd wine64 wine32 libvulkan1 libvulkan1:i386 xvfb \
    && rm -rf /var/lib/apt/lists/*

# Créer le dossier du serveur et définir le répertoire de travail
RUN mkdir -p /home/steam/server
WORKDIR /home/steam

# Copier le script de démarrage dans l'image
COPY start.sh /start.sh
RUN chmod +x /start.sh

# Lancer le script en tant que steam par défaut
USER steam
ENTRYPOINT ["/start.sh"]
