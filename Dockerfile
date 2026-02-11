ARG GOVERSION=1.23.8
ARG TARGETARCH
FROM golang:${GOVERSION}-alpine3.20 AS builder
ARG GOARCH
ENV GOARCH=${TARGETARCH}
WORKDIR /go/src/k8s.io/kube-state-metrics/
COPY . /go/src/k8s.io/kube-state-metrics/
RUN go mod download
RUN apk add --no-cache make gcc
RUN make build-local

ENTRYPOINT ["./kube-state-metrics", "--port=8080", "--telemetry-port=8081"]

EXPOSE 8080 8081
