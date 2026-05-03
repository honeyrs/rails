FROM alpine:latest
RUN apk add tinyproxy
RUN echo 'Port 8888' > /etc/tinyproxy/tinyproxy.conf
RUN echo 'Allow 0.0.0.0' >> /etc/tinyproxy/tinyproxy.conf
RUN echo 'ConnectPort 443' >> /etc/tinyproxy/tinyproxy.conf
RUN echo 'LogLevel Info' >> /etc/tinyproxy/tinyproxy.conf
RUN echo 'MaxClients 100' >> /etc/tinyproxy/tinyproxy.conf
CMD ["tinyproxy", "-d"]
