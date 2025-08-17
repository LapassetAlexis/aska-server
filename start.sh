#!/bin/bash
set -e

# Valeurs par défaut
SERVER_NAME="${SERVER_NAME:-ASKA Docker}"
PASSWORD="${PASSWORD:-}"
KEEP_WORLD_ALIVE="${KEEP_WORLD_ALIVE:-false}"
TZ="${TZ:-UTC}"
STEAM_TOKEN="${STEAM_TOKEN:-}"

# Vérifier que le token Steam est fourni
if [ -z "$STEAM_TOKEN" ]; then
  echo "[ERROR] La variable STEAM_TOKEN n'est pas définie. Générer un GSLT sur Steam et définissez STEAM_TOKEN."
  exit 1
fi

echo "-------------------------------------"
echo "Démarrage du serveur ASKA"
echo "  SERVER_NAME      = $SERVER_NAME"
echo "  PASSWORD         = $PASSWORD"
echo "  KEEP_WORLD_ALIVE = $KEEP_WORLD_ALIVE"
echo "  TZ               = $TZ"
echo "-------------------------------------"

# Définir le fuseau horaire
ln -snf /usr/share/zoneinfo/$TZ /etc/localtime
echo $TZ > /etc/timezone

# Répertoire du serveur
SERVER_DIR="/home/aska/server_files"

# Créer le fichier server properties.txt
PROPERTIES_FILE="$SERVER_DIR/server properties.txt"

echo "Génération du fichier server properties.txt..."
cat > "$PROPERTIES_FILE" <<EOF
display name = $SERVER_NAME
server name = $SERVER_NAME
password = $PASSWORD
steam game port = 27016
steam query port = 27015
authentication token = $STEAM_TOKEN
region = default
keep server world alive = $KEEP_WORLD_ALIVE
mode = normal
autosave style = every morning
EOF

echo "Fichier server properties.txt généré :"
cat "$PROPERTIES_FILE"

# Lancer le serveur en mode verbeux
cd "$SERVER_DIR"
echo "Lancement du serveur ASKA avec logs détaillés..."
xvfb-run --auto-servernum wine AskaServer.exe -log -server -port 27016
