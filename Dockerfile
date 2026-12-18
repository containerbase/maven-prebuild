FROM ghcr.io/containerbase/base:15.1.45@sha256:b218bdf3eb0589f3cd082442981009d95857cb41f34d7c3d88798bcfb2ecf997

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
