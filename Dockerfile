FROM node:20-alpine

RUN corepack enable
# Létrehozzuk az npmdev usert 1002-es UID/GID párossal
RUN addgroup -g 1002 npmdev && \
    adduser -u 1002 -G npmdev -s /bin/sh -D npmdev

WORKDIR /app
