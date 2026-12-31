FROM ghcr.io/containerbase/base:15.1.71@sha256:e0117835b60dc9139f30e6de205be2ce64253dc509ab903d2bde405a17bdf565

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
