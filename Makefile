LDFLAGS ?= -ldflags "-s -w"

ARGS = $(filter-out $@,$(MAKECMDGOALS))

%:
	@:

all: run

run:
	go run $(LDFLAGS) . $(ARGS)

build:
	go build $(LDFLAGS) -o closest .

fmt:
	@go fmt ./...

test:
	@go test -v ./...

lint:
	@golangci-lint run

clean:
	@rm -f closest

install: build
	@mv closest $(GOPATH)/bin/ || mv closest /usr/local/bin/

.PHONY: all run build fmt test lint clean install
