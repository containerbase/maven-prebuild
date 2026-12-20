FROM ghcr.io/containerbase/base:15.1.51@sha256:07fff451d5a6bc60b8bdb0275056653b2ffbefe9b77a91bc7e0c08f171ed036e

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
