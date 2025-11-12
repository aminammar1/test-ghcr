APP= bank-api
BIN= bin/$(APP)


.PHONY: build run test clean


build:
	mkdir -p bin
	go build -o $(BIN) .

run:
	env $$(grep -v '^\s*#' .env | xargs) go run .

test:
	go test ./...

clean:
	rm -rf bin

help:
	@echo "make build      # builds $(BIN)"
	@echo "make run        # runs go run . with .env variables"
	@echo "make test       # runs go tests"
	@echo "make clean      # removes bin/"