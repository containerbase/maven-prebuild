FROM ghcr.io/containerbase/base:15.1.47@sha256:2a9ff8ad439b8965c0c0101ac953342f31e6848afe2a1fb73a7929ff3734c80a

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
