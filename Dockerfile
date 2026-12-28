FROM ghcr.io/containerbase/base:15.1.64@sha256:a9de2e1fe9c5f42f1b16b1a2ba8079ac5ccc1a3cd26d6c6f3f86221dbb6ff9ca

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
