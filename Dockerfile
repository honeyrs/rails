# Dockerfile for Railway
FROM alpine:latest
RUN apk add socat
CMD socat TCP-LISTEN:1080,fork,reuseaddr TCP:netbanking.hdfcbank.com:443
