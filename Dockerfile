FROM ghcr.io/containerbase/base:15.1.50@sha256:c5ec2ef45a7059300aef296cdece64cff3bfa997d2e3ffd679a4c3df9c941b00

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
