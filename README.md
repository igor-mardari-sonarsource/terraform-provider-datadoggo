# terraform-provider-datadoggo

Terraform provider implementing the `datadoggo_notebook` resource for managing
[Datadog Notebooks](https://docs.datadoghq.com/notebooks/) as infrastructure-as-code.

This is a fork of [nguyenanhducs/terraform-provider-datadoggo](https://github.com/nguyenanhducs/terraform-provider-datadoggo) —
see [VENDORED.md](VENDORED.md) for the upstream commit, license (MPL-2.0), and what changed.

## Usage

```hcl
terraform {
  required_providers {
    datadoggo = {
      source = "registry.terraform.io/igor-mardari-sonarsource/datadoggo"
    }
  }
}

provider "datadoggo" {}
```

See [docs/index.md](docs/index.md) for the full provider schema and
[docs/resources/notebook.md](docs/resources/notebook.md) for the resource schema.

## License

MPL-2.0 — see [LICENSE](LICENSE).
