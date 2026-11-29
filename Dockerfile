FROM ubuntu:22.04

RUN apt-get update && apt-get install -y wget unzip ca-certificates && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN wget -q https://github.com/godotengine/godot/releases/download/4.7.2-stable/Godot_v4.7.2-stable_linux.x86_64.zip \
    && unzip Godot_v4.7.2-stable_linux.x86_64.zip \
    && mv Godot_v4.7.2-stable_linux.x86_64 godot \
    && chmod +x godot \
    && rm Godot_v4.7.2-stable_linux.x86_64.zip

COPY servidor.pck ./

CMD ["./godot", "--headless", "--main-pack", "servidor.pck", "--server"]