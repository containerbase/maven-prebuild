FROM ghcr.io/containerbase/base:15.1.7@sha256:576ac9e89330d58414447e1979f3e937bf83e99a1f383081fa94f4c5f221592e

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
