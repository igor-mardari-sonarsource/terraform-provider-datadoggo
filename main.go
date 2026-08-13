// Copyright IBM Corp. 2021, 2025
// SPDX-License-Identifier: MPL-2.0
//
// Fork of https://github.com/nguyenanhducs/terraform-provider-datadoggo, republished
// under this namespace so it can be depended on directly from the public Terraform
// registry. See VENDORED.md for upstream links, the forked commit, and what changed.

package main

import (
	"context"
	"flag"
	"log"

	"github.com/igor-mardari-sonarsource/terraform-provider-datadoggo/internal/provider"
	"github.com/hashicorp/terraform-plugin-framework/providerserver"
)

// version is overwritten at release time by goreleaser via -X main.version={{.Version}}.
var version = "dev"

func main() {
	var debug bool

	flag.BoolVar(&debug, "debug", false, "set to true to run the provider with support for debuggers like delve")
	flag.Parse()

	opts := providerserver.ServeOpts{
		Address: "registry.terraform.io/igor-mardari-sonarsource/datadoggo",
		Debug:   debug,
	}

	err := providerserver.Serve(context.Background(), provider.New(version), opts)

	if err != nil {
		log.Fatal(err.Error())
	}
}
