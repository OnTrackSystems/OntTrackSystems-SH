#!/bin/bash

echo "🔄 Atualizando lista de pacotes..."
sudo apt update

echo "📦 Instalando Java Runtime, Java Development Kit, Git e Python..."
sudo apt install default-jre -y
sudo apt install default-jdk -y
sudo apt install git -y
sudo apt install python3 -y
sudo apt install python3-pip -y

# Instalar as dependências Python via apt
echo "📦 Instalando as bibliotecas Python necessárias via apt..."
sudo apt install python3-psutil python3-pandas python3-boto3 -y  # Instalando bibliotecas via apt

# Verificar se o repositório Java já foi clonado
if [ -d "OnTrackSystems.jar" ]; then
    echo "📂 Repositório Java já existe, fazendo git pull..."
    cd OnTrackSystems.jar
    git pull
    cd ..
else
    echo "📁☕ Clonando o repositório Java..."
    git clone https://github.com/OnTrackSystems/OnTrackSystems.jar.git
fi

# Clonando o repositório Python
if [ -d "OnTrack-Systems.Python" ]; then
    echo "📂 Repositório Python já existe, fazendo git pull..."
    cd OnTrack-Systems.Python
    git pull
    cd ..
else
    echo "📁🐍 Clonando o repositório Python..."
    git clone https://github.com/OnTrackSystems/OnTrack-Systems.Python.git
fi

echo "✅ Processo concluído! Para executar a aplicação não esquece de acessar o diretório Java ou Python!"


