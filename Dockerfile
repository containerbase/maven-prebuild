FROM ghcr.io/containerbase/base:15.1.42@sha256:55bad2aab2c323eb7e3c72c344b33cc51fb2c991c043ea5207f5454c74ab6379

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
