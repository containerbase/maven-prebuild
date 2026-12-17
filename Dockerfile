FROM ghcr.io/containerbase/base:15.1.43@sha256:99cccf9bbd1876d33ada37cbae5891e6a0d25a4c419ebf83be51d48bbeb6d44e

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
