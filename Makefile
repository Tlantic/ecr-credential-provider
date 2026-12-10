SHELL = /bin/bash
PROJECT = "ecr-credential-provider"
VERSION ?= $(shell git describe --dirty --tags --match='v*')
GOBUILD_OPTS = -ldflags="-s -w -X k8s.io/component-base/version.gitVersion=${VERSION} main.gitVersion=${VERSION}"

.PHONY: mod
mod:
	go mod tidy

.PHONY: build
build:
	CGO_ENABLED=0 GOOS=linux GOARCH=amd64 go build -a -mod=vendor ${GOBUILD_OPTS} -o ${PROJECT}

.PHONY: build-arm64
build-arm64:
	CGO_ENABLED=0 GOOS=linux GOARCH=arm64 go build -a -mod=vendor ${GOBUILD_OPTS} -o ${PROJECT}

.PHONY: run
run:
	go run -mod=vendor ./main.go

checksums:
	sha256sum bin/${PROJECT} > bin/${PROJECT}.sha256