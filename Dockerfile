FROM alpine:3.25
RUN apk add --no-cache fastfetch
COPY config.jsonc /etc/hello-system/config.jsonc
COPY --chmod=755 hello-system.sh /usr/local/bin/hello-system
USER nobody
ENTRYPOINT ["/usr/local/bin/hello-system"]
