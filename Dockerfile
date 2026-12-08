FROM ghcr.io/containerbase/base:15.1.20@sha256:bbf6602adbbd0c244eaa78cba5b12c3d1cbb5e8ed6309c693dbe5dc7a596cdbc

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
