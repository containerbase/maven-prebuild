FROM ghcr.io/containerbase/base:15.1.12@sha256:34a006044dea9b35e7dc8b601cbf91c1983b25a45bc451d1a80e9acec86bd813

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
