FROM ghcr.io/containerbase/base:15.1.63@sha256:dd49e33e614d59365bb3d712b52b0658e93484ad36f553a3b9691a064ad9fcd4

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
