FROM ghcr.io/containerbase/base:15.1.4@sha256:5c1bcf1a9aa80b84d0d5ae1f1cec8fa1d68d6f3736f073fe352dde0e272ca207

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
