FROM ghcr.io/containerbase/base:15.1.61@sha256:f42c11c2336de462ea0fb40101d83d0a4ce049d0b972994f398cd107e2a9b3af

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
