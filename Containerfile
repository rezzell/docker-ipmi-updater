FROM alpine:3.23 AS source
RUN apk add --no-cache ca-certificates git
RUN git clone https://gist.github.com/ddd0a7ad6ed2d9ce7bf99a94f1392d14.git /src && \
    cd /src && git checkout --detach f9aa9c268eab3d2cf40184d49dda9ae9139b0259 && \
    echo "0f3f51f646e7439638d5adf10abe9e21a8d6255610b55044ae927c74fdaeff38  ipmi-updater.py" | sha256sum -c -

FROM alpine:3.23
RUN apk add --no-cache ca-certificates python3 py3-requests py3-openssl
WORKDIR /opt/app
COPY --from=source --chmod=755 /src/ipmi-updater.py /usr/local/bin/ipmi-updater.py
RUN python3 -c 'from OpenSSL import crypto; import requests' && ipmi-updater.py --help >/dev/null
ENTRYPOINT ["/usr/local/bin/ipmi-updater.py"]
