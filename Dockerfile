FROM ghcr.io/containerbase/base:15.1.69@sha256:e2a6cb906b119fceea6678e397ad34db2cd5d437f71ac30a7e1185cdc20e7fa8

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
