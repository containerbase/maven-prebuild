FROM ghcr.io/containerbase/base:15.1.3@sha256:003053cc1591ef00c0f948932efa85963be4b0e344053cbb51d3cf6f9225d67b

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
