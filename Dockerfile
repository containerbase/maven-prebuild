FROM ghcr.io/containerbase/base:15.1.70@sha256:0cb74f206a1cddcdf4f8e7a16a700e182b38e0f857b183974e6b3b2fd0159e7f

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
