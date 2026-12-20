FROM ghcr.io/containerbase/base:15.1.49@sha256:3c4d4bbddc78193aa375bb5373b5edec54890f8432689d59176138a6c0a9b4c4

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
