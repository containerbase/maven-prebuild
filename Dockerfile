FROM ghcr.io/containerbase/base:15.1.2@sha256:2eb59855d323a61641a7880a14a3556670e899f05e9c63dbbf4a60b985987131

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
