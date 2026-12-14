ARG NODE_VERSION=22
FROM node:${NODE_VERSION}-alpine3.24

LABEL org.opencontainers.image.source="https://github.com/Countingup/docker-node"

RUN apk upgrade --no-cache && \
    apk add --no-cache --update --upgrade \
    git \
    openssh-client \
    make \
    bash \
    coreutils \
    zip \
    jq \
    aws-cli \
    curl && \
    # Installing twice to work around https://github.com/npm/cli/issues/9151 \
    npm i -g npm@~11.11.0 && \
    npm i -g npm@^11.0.0 && \
    # npm bundles an old brace-expansion (GHSA-6jwq-xf8q-xcwh); no npm release ships the fix yet \
    N=/usr/local/lib/node_modules/npm/node_modules && \
    mkdir /tmp/fix && cd /tmp/fix && \
    npm i --no-audit --no-fund --ignore-scripts brace-expansion@^5.0.13 && \
    cp -r node_modules/brace-expansion/. $N/brace-expansion/ && \
    cp -r node_modules/balanced-match/. $N/balanced-match/ && \
    cd / && rm -rf /tmp/fix && \
    rm -rf /root/.npm/_cacache # clears npm cache to save some space
