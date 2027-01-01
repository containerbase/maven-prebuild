FROM ghcr.io/containerbase/base:15.1.73@sha256:c1505246f77b2e288a4e0950ac14153be44e422abdb0be3f169ed321dc580063

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
