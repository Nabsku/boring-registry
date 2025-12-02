FROM vanreg.itsg.de/hub.docker.com/golang:1.24.4-alpine as builder
ARG VERSION=latest

COPY dist/boring-registry_${VERSION}_linux_amd64.tar.gz /tmp/boring_registry.tar.gz

RUN tar -xzf /tmp/boring_registry.tar.gz -C /tmp && \
    mv /tmp/boring-registry /boring-registry \
    && chmod +x /boring-registry

FROM vanreg.itsg.de/gcr.io/distroless/static-debian12:nonroot@sha256:e8a4044e0b4ae4257efa45fc026c0bc30ad320d43bd4c1a7d5271bd241e386d0
ARG VERSION=latest

LABEL maintainer="Test"
LABEL org.opencontainers.image.source="gcr.io/distroless/static-debian12:nonroot"
LABEL org.opencontainers.image.title="boring-registry"
LABEL org.opencontainers.image.version=${VERSION}

COPY --from=builder /boring-registry /boring-registry
