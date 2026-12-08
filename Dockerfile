FROM ghcr.io/containerbase/base:15.1.19@sha256:c9e0ab46dd54d7284a777b80967a595feb74c1425eabf8e92aa66eb9af381f49

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
