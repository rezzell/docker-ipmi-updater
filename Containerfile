FROM alpine:3.20

RUN apk add --no-cache ca-certificates git

WORKDIR /opt/app

RUN set -eu; \
    git clone --depth 1 https://gist.github.com/ddd0a7ad6ed2d9ce7bf99a94f1392d14.git /tmp/gist; \
    script="$(find /tmp/gist -maxdepth 1 -type f | sort | head -n 1)"; \
    test -n "$script"; \
    install -m 755 "$script" /usr/local/bin/ipmi-updater.py; \
    rm -rf /tmp/gist

ENTRYPOINT ["/usr/local/bin/ipmi-updater.py"]
