FROM ghcr.io/containerbase/base:15.1.35@sha256:56e48136c038400ce35835f337761ff5887f6930703aa8a01d8f5fae8fd7616d

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
