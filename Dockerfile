FROM ghcr.io/lavalink-devs/lavalink:4

# Lavalink's official image reads this file from /opt/Lavalink/application.yml
COPY --chown=322:322 application.yml /opt/Lavalink/application.yml
