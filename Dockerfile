FROM ghcr.io/containerbase/base:15.1.16@sha256:c6224192d4c6b3f3c418ea17d37b0f4000672bddcf273fc3d9c0d99043b9e2c5

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
