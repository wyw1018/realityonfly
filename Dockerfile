FROM alpine:latest

RUN apk add --no-cache ca-certificates \
    && mkdir -p /etc/xray /usr/bin

COPY --from=teddysun/xray:latest /usr/bin/xray /usr/bin/xray

COPY ./config-generated.json /etc/xray/config.json

EXPOSE 443

CMD ["/usr/bin/xray", "run", "-c", "/etc/xray/config.json"]
