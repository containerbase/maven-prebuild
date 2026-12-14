FROM ghcr.io/containerbase/base:15.1.34@sha256:aeb0419cdff9b1cc7614dd42b640e430cbf9bf68e868ebfad4396ab2e82ed40f

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
