FROM ghcr.io/containerbase/base:15.1.1@sha256:ed7ec130559e108238a0e2bee40cc96c214f3f7638b8960aa531e1445f20a745

# required to test maven
# TODO: only lts
# renovate: datasource=java-version packageName=java-jre?os=linux&architecture=x64
RUN install-tool java-jre 17.0.21+100000002

ENTRYPOINT [ "dumb-init", "--", "builder.sh" ]

ENV TOOL_NAME=maven

COPY bin /usr/local/bin

ARG DEBUG

RUN install-builder.sh
