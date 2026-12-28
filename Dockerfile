#FROM alpine:latest
FROM teddysun/xray:latest
RUN apk add --no-cache ca-certificates \
    && mkdir -p /etc/xray
#    /usr/bin /usr/share/xray

#COPY --from=teddysun/xray:latest /usr/bin/xray /usr/bin/xray

#COPY --from=teddysun/xray:latest /usr/share/xray/geosite.dat /usr/share/xray/geosite.dat
#COPY --from=teddysun/xray:latest /usr/share/xray/geoip.dat /usr/share/xray/geoip.dat

COPY ./config.json /etc/xray/config.json

#EXPOSE 443

#CMD ["/usr/bin/xray", "run", "-c", "/etc/xray/config.json"]
