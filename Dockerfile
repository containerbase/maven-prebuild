FROM ghcr.io/containerbase/base:15.1.53@sha256:22ca09a8d3b327f384e89d25880106ba756d33b1c46de5c1e02965589b663426

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
