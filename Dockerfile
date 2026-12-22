FROM ghcr.io/containerbase/base:15.1.54@sha256:840600b6b59f8343b61b41572d0c69624f5a59ac9bf731bf82bebc0dd39e61bf

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
