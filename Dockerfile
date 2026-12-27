FROM ubuntu:22.04

RUN apt-get update && apt-get install -y ca-certificates curl libfontconfig1 && rm -rf /var/lib/apt/lists/*

WORKDIR /app

RUN curl -fSL -o servidor.x86_64 "COLA_AQUI_O_LINK_DIRETO_DO_SERVIDOR_X86_64" \
 && curl -fSL -o servidor.pck "COLA_AQUI_O_LINK_DIRETO_DO_SERVIDOR_PCK" \
 && chmod +x servidor.x86_64 \
 && ls -lh servidor.x86_64 servidor.pck

CMD ["./servidor.x86_64", "--headless", "--main-pack", "servidor.pck", "--server", "--verbose"]
