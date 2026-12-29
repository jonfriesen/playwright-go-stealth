.DEFAULT_GOAL := check

.PHONY: fmt fmt-check vet fix fix-check build test test-race tidy tidy-check check

## fmt: Format Go source files.
fmt:
	go fmt ./...

## fmt-check: Fail if Go source files need formatting.
fmt-check:
	@set -e; files="$$(gofmt -l .)"; \
	if [ -n "$$files" ]; then \
		printf 'Run make fmt to format:\n%s\n' "$$files"; \
		gofmt -d .; \
		exit 1; \
	fi

## vet: Check Go source for suspicious constructs.
vet:
	go vet ./...

## fix: Apply Go source modernizations.
fix:
	go fix ./...

## fix-check: Report pending Go fixes without changing source files.
fix-check:
	go fix -diff ./...

## build: Compile the package and example.
build:
	go build ./...

## test: Run all Go tests.
test:
	go test ./...

## test-race: Run all Go tests with the race detector.
test-race:
	go test -race ./...

## tidy: Update module requirements and checksums.
tidy:
	go mod tidy

## tidy-check: Check module tidiness without changing module files.
tidy-check:
	go mod tidy -diff

## check: Run the same checks as CI.
check: fmt-check fix-check tidy-check vet build test-race

## update-stealth-js: Updates the stealth js script
.PHONY: update-stealth-js
update-stealth-js:
	@which npx > /dev/null 2>&1 || { echo >&2 "npx is not installed. Please install it first."; exit 1; }
	@npx extract-stealth-evasions

