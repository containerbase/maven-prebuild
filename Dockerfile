FROM ghcr.io/containerbase/base:15.1.14@sha256:d4d52db0ec0d7e85851baea72f529e9db1e3b4fc5fa60386bc100ba3ba1a69c2

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
