variable "github_repository" {
  type        = string
  description = "GitHub repository to store Flux manifests, in the owner/name form"
}

variable "target_path" {
  type        = string
  default     = "clusters"
  description = "Flux manifests subdirectory"
}

variable "private_key" {
  type        = string
  sensitive   = true
  description = "SSH private key (PEM) of a deploy key with write access to the repository"
}

variable "kubernetes_host" {
  type        = string
  description = "Kubernetes API server URL"
}

variable "kubernetes_cluster_ca_certificate" {
  type        = string
  description = "PEM-encoded CA certificate of the Kubernetes API server"
}

variable "kubernetes_token" {
  type        = string
  default     = null
  sensitive   = true
  description = "Bearer token for the Kubernetes API (e.g. GKE); leave null when using a client certificate"
}

variable "kubernetes_client_certificate" {
  type        = string
  default     = null
  description = "PEM-encoded client certificate for the Kubernetes API (e.g. kind); leave null when using a token"
}

variable "kubernetes_client_key" {
  type        = string
  default     = null
  sensitive   = true
  description = "PEM-encoded client key matching kubernetes_client_certificate"
}

variable "delete_git_manifests" {
  type        = bool
  default     = true
  description = "Delete the Flux manifests from the repository on destroy"
}
