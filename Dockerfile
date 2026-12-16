FROM ghcr.io/containerbase/base:15.1.38@sha256:92ef3e0f192b70753bb8de06700bfef8ce5aadbe138b7db623418ae456749b0d

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
