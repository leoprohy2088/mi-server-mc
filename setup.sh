#!/bin/bash

echo "=== Configurando Servidor PaperMC para GitHub Codespaces ==="

# 1. Instalar Java 21 y herramientas esenciales
sudo apt update
sudo apt install -y openjdk-21-jre-headless curl gpg

# 2. Instalar el túnel de Playit.gg
curl -SsL https://playit-cloud.github.io/ppa/key.gpg | gpg --dearmor | sudo tee /etc/apt/trusted.gpg.d/playit.gpg >/dev/null
echo "deb [signed-by=/etc/apt/trusted.gpg.d/playit.gpg] https://playit-cloud.github.io/ppa/data ./" | sudo tee /etc/apt/sources.list.d/playit-cloud.list
sudo apt update && sudo apt install -y playit

# 3. Crear carpeta del servidor y descargar PaperMC (Versión 1.20.4)
mkdir -p server && cd server
if [ ! -f "server.jar" ]; then
    echo "Descargando PaperMC..."
    curl -o server.jar https://api.papermc.io/v2/projects/paper/versions/1.20.4/builds/496/downloads/paper-1.20.4-496.jar
fi

# 4. Configuraciones de rendimiento y modo No-Premium
echo "eula=true" > eula.txt
echo "online-mode=false" > server.properties
echo "view-distance=4" >> server.properties
echo "simulation-distance=3" >> server.properties
echo "max-players=25" >> server.properties

# 5. Iniciar Playit en segundo plano
echo "Iniciando túnel público de Playit..."
playit &

# 6. Arrancar Minecraft con 6 GB de RAM (dejando 2 GB libres para el sistema)
echo "¡Encendiendo el servidor de Minecraft!"
java -Xms6G -Xmx6G -XX:+UseG1GC -jar server.jar nogui
