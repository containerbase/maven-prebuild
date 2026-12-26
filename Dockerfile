FROM ghcr.io/containerbase/base:15.1.60@sha256:d2c74a0f7a8723464979d6f546151d0c08805bab0a61a03b9b27587bb3673126

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
