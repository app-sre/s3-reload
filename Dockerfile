FROM registry.access.redhat.com/ubi9/go-toolset:1.27.5-1797464484@sha256:9d2c552330994b69aa786b2b7f0c74b4eee4eef7fc0cd5e855e367d99df95cf3 AS builder
COPY . .
RUN CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -o out/s3-reload s3-reload.go
LABEL konflux.additional-tags="1.0.0"

FROM registry.access.redhat.com/ubi9-minimal:9.9-1797412463@sha256:cdad2bb34938366adda32bf0577b401825b78c0f07bcf2bbd3242b684320a5eb
COPY --from=builder /opt/app-root/src/out/s3-reload /s3-reload
ENTRYPOINT ["/s3-reload"]
