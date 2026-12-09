FROM registry.access.redhat.com/ubi9/go-toolset:1.27.4-1796287627@sha256:831fdebca4c476fd1346372cb956d3080f9b6f438100c49f88088791dd3f5b92 AS builder
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o out/s3-reload s3-reload.go
LABEL konflux.additional-tags="1.0.0"

FROM registry.access.redhat.com/ubi9-minimal:9.9-1796753429@sha256:d529488be6796da23a6957df54c1ba7319372de0b1e35f941626998ccdbcfa2b
COPY --from=builder /opt/app-root/src/out/s3-reload /s3-reload
ENTRYPOINT ["/s3-reload"]
