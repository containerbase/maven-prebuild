FROM ghcr.io/containerbase/base:15.1.21@sha256:cbf5c8a709920d0503ff25bbc8c78fa1887d3bb31192394f0988e69174f7f8cd

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
