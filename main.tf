provider "flux" {
  # Credentials come from inputs, never from a kubeconfig file: a default
  # config_path would point at whatever cluster ~/.kube/config is using.
  kubernetes = {
    host                   = var.kubernetes_host
    cluster_ca_certificate = var.kubernetes_cluster_ca_certificate
    token                  = var.kubernetes_token
    client_certificate     = var.kubernetes_client_certificate
    client_key             = var.kubernetes_client_key
  }
  git = {
    url = "ssh://git@github.com/${var.github_repository}.git"
    ssh = {
      username    = "git"
      private_key = var.private_key
    }
  }
}

resource "flux_bootstrap_git" "this" {
  path                 = var.target_path
  delete_git_manifests = var.delete_git_manifests
}
