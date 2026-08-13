# Fork provenance: terraform-provider-datadoggo

This repository is a fork of
[nguyenanhducs/terraform-provider-datadoggo](https://github.com/nguyenanhducs/terraform-provider-datadoggo),
a Terraform provider implementing the `datadoggo_notebook` resource (Datadog
Notebooks — not covered by the official `DataDog/datadog` provider).

- **Upstream**: https://github.com/nguyenanhducs/terraform-provider-datadoggo
- **Upstream releases** (check here for newer versions/security fixes):
  https://github.com/nguyenanhducs/terraform-provider-datadoggo/releases
- **Upstream commits since we forked**:
  https://github.com/nguyenanhducs/terraform-provider-datadoggo/commits/main
- **Forked version**: v0.1.7
- **Forked commit**: `ed46007c09a20e1b0477c2bfb959ece1c74827dc`
- **License**: MPL-2.0 (see `LICENSE`, unchanged from upstream) —
  modifications to existing files stay under MPL-2.0; new files added here
  may carry their own copyright header, but the whole work remains MPL-2.0.
- **Why forked**: the upstream project had no CI/release tooling vendored in
  when this fork was first taken as a subdirectory of
  [SonarSource/sonarcloud-datadog-observability](https://github.com/SonarSource/sonarcloud-datadog-observability)
  (see that repo's git history, ticket SC-54918/SC-55137) and was originally
  consumed as an internally-built binary. This repository extracts that fork
  so it can be depended on directly from the public Terraform registry
  instead.

## Changed from upstream

| | Upstream | This fork |
|---|---|---|
| Go module path | `github.com/nguyenanhducs/terraform-provider-datadoggo` | `github.com/igor-mardari-sonarsource/terraform-provider-datadoggo` |
| Provider `TypeName` | `datadoggo` | `datadoggo` (unchanged) |
| Resource type | `datadoggo_notebook` | `datadoggo_notebook` (unchanged) |
| Provider address | `registry.terraform.io/nguyenanhducs/datadoggo` | `registry.terraform.io/igor-mardari-sonarsource/datadoggo` |

Only the Go module path and the provider address changed — `TypeName` and
resource type names stay `datadoggo`/`datadoggo_notebook` so `.tf` configs
only need a `source` update, not resource-block renames.

**To pull in an upstream fix:** clone the tagged upstream release fresh,
diff it against the forked commit above (`ed46007`) to isolate the actual
upstream change, then re-apply that diff on top of this fork by hand.
Nothing here notifies automatically — check the upstream releases/commits
links above periodically for security fixes.

## Releasing

Tag a semver release (`vX.Y.Z`); the GitHub Actions release workflow
(`.github/workflows/release.yml`) runs goreleaser, which builds, signs
(with the GPG key registered on the public registry namespace), and
publishes the release — the public Terraform registry picks it up
automatically from the GitHub release.
