FROM registry.access.redhat.com/ubi9/go-toolset:1.27.4-1797222830@sha256:c789b3c990cffaea55fed05bbcbb878d678d59cb3cb0c2e679c7e39430add291 AS builder
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o out/s3-reload s3-reload.go
LABEL konflux.additional-tags="1.0.0"

FROM registry.access.redhat.com/ubi9-minimal:9.9-1796881798@sha256:969c614c9128a36df6652a1b2a4e8cd20f3bb8ee0e95b4a2942389d374e82d74
COPY --from=builder /opt/app-root/src/out/s3-reload /s3-reload
ENTRYPOINT ["/s3-reload"]
