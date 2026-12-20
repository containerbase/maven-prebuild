FROM ghcr.io/containerbase/base:15.1.52@sha256:9d6121fde71213a3f4c275b37dfb98ac2b35a970faebecfef9ed19d1be28e6cd

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
