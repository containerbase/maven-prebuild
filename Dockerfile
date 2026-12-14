FROM ghcr.io/containerbase/base:15.1.31@sha256:174c85e0356918d32fc5f51628222820254aa31c2c8fe0da55c4d510c2711112

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
