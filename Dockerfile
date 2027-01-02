FROM ghcr.io/containerbase/base:15.1.74@sha256:bba39472d12bb25a21914f101fbfd92fad093d976f71fe22de4380aceac043ad

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
