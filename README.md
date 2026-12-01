# Terraform Flux Bootstrap Git Module

Bootstraps [Flux](https://fluxcd.io/) into a Kubernetes cluster with the `fluxcd/flux` provider:
installs the Flux controllers and commits their manifests to a GitHub repository, which Flux then
keeps in sync.

- Git access over SSH with a deploy key (no personal access token in the cluster).
- Kubernetes access from explicit credentials (host + CA + token or client certificate), so no
  kubeconfig file is read.

## Usage

GKE (token):

```hcl
module "flux_bootstrap" {
  source                            = "github.com/vystepanenko/tf-fluxcd-flux-bootstrap"
  github_repository                 = "${var.GITHUB_OWNER}/${var.FLUX_GITHUB_REPO}"
  private_key                       = module.tls_private_key.private_key_pem
  kubernetes_host                   = module.gke_cluster.config_host
  kubernetes_cluster_ca_certificate = module.gke_cluster.config_ca
  kubernetes_token                  = module.gke_cluster.config_token
}
```

kind (client certificate):

```hcl
module "flux_bootstrap" {
  source                            = "github.com/vystepanenko/tf-fluxcd-flux-bootstrap"
  github_repository                 = "${var.GITHUB_OWNER}/${var.FLUX_GITHUB_REPO}"
  private_key                       = module.tls_private_key.private_key_pem
  kubernetes_host                   = module.kind_cluster.endpoint
  kubernetes_cluster_ca_certificate = module.kind_cluster.ca
  kubernetes_client_certificate     = module.kind_cluster.crt
  kubernetes_client_key             = module.kind_cluster.client_key
}
```

The repository must already exist with an initial commit, and the public half of `private_key`
must be added to it as a deploy key with write access.

## Inputs

| Name | Description | Default |
|---|---|---|
| `github_repository` | Repository in the `owner/name` form | — (required) |
| `target_path` | Path in the repository for the cluster manifests | `clusters` |
| `private_key` | SSH private key (PEM) of the deploy key | — (required) |
| `kubernetes_host` | Kubernetes API server URL | — (required) |
| `kubernetes_cluster_ca_certificate` | PEM CA certificate of the API server | — (required) |
| `kubernetes_token` | Bearer token (use this **or** the client certificate) | `null` |
| `kubernetes_client_certificate` | PEM client certificate | `null` |
| `kubernetes_client_key` | PEM client key | `null` |
| `delete_git_manifests` | Remove the Flux manifests from the repository on destroy | `true` |

## Outputs

None.

## License

This module is licensed under the MIT License. See the LICENSE file for details.
