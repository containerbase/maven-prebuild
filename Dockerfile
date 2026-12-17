FROM ghcr.io/containerbase/base:15.1.40@sha256:d1a686373c5613ecde81881a863d48bed7128cdad4f3500f0b72d2b70f0949ab

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
