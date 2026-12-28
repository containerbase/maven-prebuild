FROM ghcr.io/containerbase/base:15.1.65@sha256:49ac519c5253bb91ff4e91e21f966125b401767d6a1d43dcd4c6b890b5ba9435

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
