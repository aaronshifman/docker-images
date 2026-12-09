# syntax=docker/dockerfile:1
FROM dhi.io/golang:1.27-debian13-dev@sha256:9a8a57d2e4e8b8539d502f819a8fd9d2827b2fe9da344b0d9a10ecff708165cf AS build

ARG VERSION
ARG SRC_SHA256

ADD --checksum=sha256:${SRC_SHA256} https://github.com/traefik/traefik/releases/download/${VERSION}/traefik-${VERSION}.src.tar.gz /tmp/traefik.src.tar.gz

RUN apt-get update && \
  apt-get install -y --no-install-recommends gzip=1.13-1+deb13u1+dhi2 && \
  rm -rf /var/lib/apt/lists/*

WORKDIR /src
RUN tar -xzf /tmp/traefik.src.tar.gz && rm /tmp/traefik.src.tar.gz

ENV GOTOOLCHAIN=local CGO_ENABLED=0

RUN --mount=type=cache,target=/go/pkg/mod go mod download && go mod verify

# same flags as upstream's Makefile, plus trimpath and the embedded tz database (no zoneinfo in the image)
ARG TARGETOS TARGETARCH
RUN --mount=type=cache,target=/go/pkg/mod --mount=type=cache,target=/root/.cache/go-build \
  GOOS=${TARGETOS} GOARCH=${TARGETARCH} go build -trimpath -tags timetzdata \
  -ldflags "-s -w -X github.com/traefik/traefik/v3/pkg/version.Version=${VERSION#v}" \
  -o /out/traefik ./cmd/traefik && \
  /out/traefik version

# minimal fs: nonroot user + world-writable /tmp
RUN mkdir -p /rootfs/etc/ssl/certs /rootfs/tmp && \
  chmod 1777 /rootfs/tmp && \
  cp /etc/ssl/certs/ca-certificates.crt /rootfs/etc/ssl/certs/ && \
  echo 'nonroot:x:65532:65532:nonroot:/nonexistent:/sbin/nologin' > /rootfs/etc/passwd && \
  echo 'nonroot:x:65532:' > /rootfs/etc/group

FROM scratch

COPY --from=build /rootfs/ /
COPY --from=build /out/traefik /usr/local/bin/traefik

USER 65532:65532
EXPOSE 80
VOLUME ["/tmp"]

ENTRYPOINT ["/usr/local/bin/traefik"]
