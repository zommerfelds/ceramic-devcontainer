FROM mcr.microsoft.com/devcontainers/universal:3
USER codespace

RUN sudo apt-get update && sudo apt-get install -y \
    curl \
    wget \
    unzip \
    build-essential \
    software-properties-common \
    && sudo apt-get clean \
    && sudo rm -rf /var/lib/apt/lists/*

RUN sudo add-apt-repository ppa:haxe/releases -y \
    && sudo apt-get update \
    && sudo apt-get install -y haxe \
    && sudo apt-get clean \
    && sudo rm -rf /var/lib/apt/lists/*

RUN mkdir -p /home/codespace/haxelib \
    && haxelib setup /home/codespace/haxelib

RUN haxelib install ceramic
RUN cd /tmp && haxelib run ceramic setup --install --global

RUN npm install -g browser-sync

WORKDIR /workspaces