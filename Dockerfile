FROM ubuntu:22.04

RUN apt-get update && apt-get install -y ca-certificates curl && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl -L -o servidor.x86_64 "https://github.com/SEU_USUARIO/servidor-capivara/releases/download/v1/servidor.x86_64" \
 && curl -L -o servidor.pck "https://github.com/SEU_USUARIO/servidor-capivara/releases/download/v1/servidor.pck" \
 && chmod +x servidor.x86_64

CMD ["./servidor.x86_64", "--headless", "--server"]
