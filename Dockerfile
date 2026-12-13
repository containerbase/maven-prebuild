FROM ghcr.io/containerbase/base:15.1.29@sha256:e18c589d6ad7748805e5648b114c21ea5fa288ee2ad035dc6aee1a5fb44d1b3d

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
