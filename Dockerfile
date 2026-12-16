FROM ghcr.io/containerbase/base:15.1.37@sha256:0ca21fc5c5134ad3293cdcf41cd89839014ffcb296ec0a6f082959efb044b6ee

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
