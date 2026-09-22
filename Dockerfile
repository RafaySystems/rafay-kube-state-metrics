ARG GOVERSION=1.26.6
ARG TARGETARCH
FROM golang:${GOVERSION}-alpine AS builder
ARG GOARCH
ENV GOARCH=${TARGETARCH}
WORKDIR /go/src/k8s.io/kube-state-metrics/
COPY . /go/src/k8s.io/kube-state-metrics/
RUN go mod download
RUN apk upgrade --no-cache && apk add --no-cache make gcc
RUN make build-local

ENTRYPOINT ["./kube-state-metrics", "--port=8080", "--telemetry-port=8081"]

EXPOSE 8080 8081
