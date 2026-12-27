FROM ubuntu:22.04

RUN apt-get update && apt-get install -y ca-certificates curl libfontconfig1 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl -fSL -o servidor.x86_64 "https://github.com/raphaelnumm-debug/servidor-capivara/releases/download/v1/servidor.x86_64" \
 && curl -fSL -o servidor.pck "https://github.com/raphaelnumm-debug/servidor-capivara/releases/download/v1/servidor.x86_64" \
 && chmod +x servidor.x86_64 \
 && ls -lh servidor.x86_64 servidor.pck

CMD ["./servidor.x86_64", "--headless", "--main-pack", "servidor.pck", "--server", "--verbose"]
