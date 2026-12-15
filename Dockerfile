FROM ghcr.io/containerbase/base:15.1.36@sha256:4bd3ab54658e10990474872d7a535bce8a36557922eafde41d62bfa3ee368ea4

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
