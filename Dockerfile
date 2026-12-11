FROM ghcr.io/containerbase/base:15.1.26@sha256:aaa88b1a5240bb89d6934b1c01d486dcad185960cbdaa21949fcba1455c462d3

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
