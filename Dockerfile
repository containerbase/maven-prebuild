FROM ghcr.io/containerbase/base:15.1.62@sha256:ae7ab9e6efedb3bd8658d773b960d7c6d52e6f17eb4d7035eca4b62db2c17780

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
