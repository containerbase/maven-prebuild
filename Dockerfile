FROM ghcr.io/containerbase/base:15.1.48@sha256:ead4637e0363f481165c50b41a51bf98807e330c5eebe5972987d4c94c7af870

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
