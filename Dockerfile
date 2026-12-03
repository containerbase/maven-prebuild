FROM ghcr.io/containerbase/base:15.1.9@sha256:f45aac052020da6eb8e7cbd1aef3b3e7e2d292fb3159fb35de9c9828b998258f

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
