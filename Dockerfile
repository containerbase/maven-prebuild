FROM ghcr.io/containerbase/base:15.1.8@sha256:e85287fed1d87040b32d48e9dc2fd470b6f4104fc5ab79834ed6b486affedfdc

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
