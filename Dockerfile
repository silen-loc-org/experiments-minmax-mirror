FROM ghcr.io/anomalyco/opencode:2.0.26

USER root

ARG TARGETARCH
ARG MISE_VERSION=v2026.10.7

RUN apk add --no-cache ca-certificates curl git \
    && addgroup -S -g 10001 opencode \
    && adduser -S -D -h /home/opencode -u 10001 -G opencode opencode \
    && install -d -o opencode -g opencode /workspace /home/opencode \
    && case "$TARGETARCH" in \
         arm64) mise_arch=arm64 ;; \
         amd64) mise_arch=x64 ;; \
         *) echo "unsupported TARGETARCH: $TARGETARCH" >&2; exit 1 ;; \
       esac \
    && curl --fail --silent --show-error --location \
         "https://github.com/jdx/mise/releases/download/${MISE_VERSION}/mise-${MISE_VERSION}-linux-${mise_arch}-musl" \
         --output /usr/local/bin/mise \
    && chmod 0755 /usr/local/bin/mise

ENV HOME=/home/opencode \
    OPENCODE_PORT=49374 \
    XDG_CONFIG_HOME=/home/opencode/.config \
    XDG_DATA_HOME=/home/opencode/.local/share \
    XDG_CACHE_HOME=/home/opencode/.cache \
    MISE_DATA_DIR=/home/opencode/.local/share/mise \
    MISE_CONFIG_DIR=/home/opencode/.config/mise \
    MISE_AUTO_INSTALL=1 \
    PATH=/home/opencode/.local/share/mise/shims:/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin

COPY --chmod=0755 docker/entrypoint.sh /usr/local/bin/entrypoint.sh
COPY --chmod=0755 docker/git-credential-env /usr/local/bin/git-credential-env
COPY --chmod=0755 docker/mise-shell /usr/local/bin/mise-shell
COPY skills/software-factory/SKILL.md /usr/local/share/opencode/skills/software-factory/SKILL.md

USER opencode
WORKDIR /workspace

EXPOSE 49374/tcp

HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 \
  CMD curl --fail --silent --show-error --output /dev/null \
    --user "opencode:${OPENCODE_SERVER_PASSWORD}" \
    http://127.0.0.1:49374/api/info || exit 1

ENTRYPOINT ["/usr/local/bin/entrypoint.sh"]
CMD ["serve", "--service", "--hostname", "0.0.0.0", "--port", "49374"]
