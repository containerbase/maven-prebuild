FROM ghcr.io/containerbase/base:15.1.5@sha256:2f7a141c4907a727ef7b87e9441173bf45dc8ef66919e1ca0dc9bb811dfd3116

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
