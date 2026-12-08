# Servidor Serverpod de producción. Se construye desde la raíz del repo:
#   docker build -f deploy/server.Dockerfile .
FROM dart:3.12.2 AS build
WORKDIR /app
COPY pubspec.lock .
COPY packages/cotizador packages/cotizador
COPY packages/dominio packages/dominio
COPY server/aether_server server/aether_server
# Espacio de trabajo solo con lo que usa el servidor (sin Flutter).
RUN printf '%s\n' 'name: _' 'environment:' '  sdk: ^3.12.2' 'workspace:' \
  '  - server/aether_server' '  - packages/cotizador' '  - packages/dominio' > pubspec.yaml
RUN dart pub get
WORKDIR /app/server/aether_server
RUN dart build cli --target bin/main.dart --output build \
  && mv build/bundle/bin/main build/bundle/bin/server \
  && mkdir -p config web migrations \
  && rm -f config/passwords.yaml

FROM alpine:latest
WORKDIR /app
COPY --from=build /runtime/ /
COPY --from=build /app/server/aether_server/build/bundle/ ./
COPY --from=build /app/server/aether_server/config/ config/
COPY --from=build /app/server/aether_server/web/ web/
COPY --from=build /app/server/aether_server/migrations/ migrations/
COPY --from=build /app/server/aether_server/lib/src/generated/protocol.yaml lib/src/generated/protocol.yaml
EXPOSE 8080
# Las contraseñas se montan en config/passwords.yaml (ver docker-compose.yml).
ENTRYPOINT ["./bin/server", "--mode=production", "--apply-migrations"]
