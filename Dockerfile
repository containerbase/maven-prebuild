FROM ghcr.io/containerbase/base:15.1.32@sha256:351cbd6b795f6fd525d9a88cb941d563bab7654f2db92b2d04fbb00015903050

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
