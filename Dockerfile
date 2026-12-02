FROM ghcr.io/containerbase/base:15.1.6@sha256:930add9874c0f1b71b20b82c6d65f34dc3697e00111ac43f5601d46645feee81

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
