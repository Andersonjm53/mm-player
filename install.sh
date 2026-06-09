#!/bin/bash
# MM PLAYER - Instalação One-Line
# bash <(curl -s https://raw.githubusercontent.com/Andersonjm53/mm-player/main/install.sh)

if [ "$EUID" -ne 0 ]; then
    exec sudo bash "$0" "$@"
    exit
fi

echo "🎬 MM PLAYER - Instalando..."
apt-get update -qq
apt-get install -y -qq curl git python3 python3-pip

mkdir -p /opt/mm-player
curl -s -o /opt/mm-player/mm-player.sh   https://raw.githubusercontent.com/Andersonjm53/mm-player/main/mm-player.sh
chmod +x /opt/mm-player/mm-player.sh

echo "✅ Download concluído!"
bash /opt/mm-player/mm-player.sh
