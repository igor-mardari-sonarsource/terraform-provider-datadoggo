BINARY := terraform-provider-datadoggo
VERSION := 0.1.7
DIST := $(CURDIR)/dist

.PHONY: build test format validate-format clean

# -trimpath strips local/absolute build paths and -buildvcs=false stops Go embedding the
# repo's current commit SHA/dirty-state into the binary — without it, two builds of identical
# source at different HEADs (e.g. a local build vs. CI's checkout of a later commit) produce
# different bytes even though tools/terraform-provider-datadoggo itself didn't change. Together
# these make the build reproducible byte-for-byte across CI jobs and local runs alike. The
# filesystem-mirror provider package gets its SHA-256 locked into .terraform.lock.hcl at plan
# time; if apply (or a differently-built binary) produced a non-identical binary, init would
# fail on a checksum mismatch.
build:
	@mkdir -p $(DIST)
	cd $(CURDIR) && CGO_ENABLED=0 go build -trimpath -buildvcs=false -ldflags="-s -w -X main.version=$(VERSION)" -o $(DIST)/$(BINARY) .

test:
	cd $(CURDIR) && go test ./...

format:
	cd $(CURDIR) && gofmt -w .

validate-format:
	@test -z "$$(gofmt -l $(CURDIR))" || { echo "gofmt found unformatted files:"; gofmt -l $(CURDIR); exit 1; }

clean:
	rm -rf $(DIST)
