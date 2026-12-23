FROM ghcr.io/containerbase/base:15.1.56@sha256:771bcb2408f28f73bcf07ebdf63e45e5cf262b52d7f252b8c9c650e0caf81db2

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
