# open.mp (GTA: San Andreas multiplayer, SA-MP compatible) server from the official Linux release.
FROM debian:trixie-slim AS fetch
ARG OMP_URL=https://github.com/openmultiplayer/open.mp/releases/download/v1.6.7.3218/open.mp-linux-x86.tar.gz
# sha256 of the official release tarball (checked at build time).
ARG OMP_SHA256=0f7bfe70bb68ea780fe24a910b69412046e53d10feb65a9d4a9de8ff1f7f1329
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl && rm -rf /var/lib/apt/lists/*
RUN curl -fsSL -o /omp.tar.gz "$OMP_URL" && sha256sum /omp.tar.gz && \
    if [ -n "$OMP_SHA256" ]; then echo "$OMP_SHA256  /omp.tar.gz" | sha256sum -c -; fi && \
    mkdir /src && tar -xzf /omp.tar.gz -C /src && find /src -maxdepth 3 | sort | head -80 && \
    D=$(dirname "$(find /src -name omp-server -type f | head -n1)") && echo "tree: $D" && mv "$D" /out

FROM debian:trixie-slim
LABEL org.opencontainers.image.title="open.mp server" \
      org.opencontainers.image.source="https://github.com/danpowell88/openmp-server"
# The server is 32-bit (x86).
RUN dpkg --add-architecture i386 && apt-get update && \
    apt-get install -y --no-install-recommends libstdc++6:i386 libatomic1:i386 libc6:i386 ca-certificates tzdata && \
    rm -rf /var/lib/apt/lists/* && \
    useradd -r -u 10001 -m -d /data -s /usr/sbin/nologin omp
COPY --from=fetch /out /opt/omp
COPY entrypoint.sh /opt/entrypoint.sh
RUN chmod 755 /opt/entrypoint.sh /opt/omp/omp-server
ENV EXTRA_ARGS=""
# /data: the server tree (config.json, gamemodes, filterscripts, scriptfiles, logs), seeded once from the release.
VOLUME ["/data"]
USER omp
WORKDIR /data
EXPOSE 7777/udp
ENTRYPOINT ["/opt/entrypoint.sh"]
