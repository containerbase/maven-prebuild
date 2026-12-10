FROM ghcr.io/containerbase/base:15.1.24@sha256:c2243b1841ec92f88fa672fb4d8c6a4d078a541eadd2c6654756e9deb0f20253

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
