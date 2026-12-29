# 1) empaqueta los datos del juego con el motor oficial
FROM node:22-bookworm-slim AS datos
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libfontconfig1 unzip && rm -rf /var/lib/apt/lists/*
WORKDIR /obra
# el juego viene en dos partes: GitHub no deja subir desde la página archivos de 25 MB
COPY juego*.zip servidor.zip ./
RUN if [ -f juego_1.zip ] && [ -f juego_2.zip ]; then unzip -q -o juego_1.zip && unzip -q -o juego_2.zip; else unzip -q -o juego.zip; fi && unzip -q -o servidor.zip
RUN node herramientas/construir.mjs

# 2) el servidor: cuentas, matchmaking, partidas y la página
FROM node:22-bookworm-slim
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates libfontconfig1 && rm -rf /var/lib/apt/lists/*
WORKDIR /app
COPY --from=datos /obra/servidor/package.json /obra/servidor/package-lock.json ./
RUN npm ci --omit=dev
COPY --from=datos /obra/servidor/godot ./godot
COPY --from=datos /obra/servidor/web ./web
COPY --from=datos /obra/servidor/src ./src
COPY --from=datos /obra/herramientas/entrada.sh /entrada.sh
RUN chmod 755 /entrada.sh && mkdir -p /app/datos && chown node:node /app/datos
ENV PORT=8080
EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s CMD node -e "fetch('http://127.0.0.1:'+process.env.PORT+'/salud').then(r=>process.exit(r.ok?0:1),()=>process.exit(1))"
ENTRYPOINT ["/entrada.sh"]
CMD ["node", "--disable-warning=ExperimentalWarning", "src/index.js"]
