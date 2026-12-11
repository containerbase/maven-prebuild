FROM ghcr.io/containerbase/base:15.1.25@sha256:7f58ce88c8fab3a547b4d7d2d7d310646ff65cc2a1e2f92625a6552165162c79

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
