FROM ghcr.io/containerbase/base:15.1.44@sha256:dd2029367f337e86e4adda25750d36fc0c91ffb439f2eb2afd10ceabc2df2838

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
