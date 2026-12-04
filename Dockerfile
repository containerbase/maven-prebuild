FROM ghcr.io/containerbase/base:15.1.10@sha256:2d5b2a50b9df7535cb1bfac8cd4b16069e1dbf4260832590d7aa8e382ee8dc2c

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
