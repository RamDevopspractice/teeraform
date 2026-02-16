variable "namespace" {
  description = "Kubernetes namespace for ArgoCD"
  type        = string
  default     = "argocd"
}

variable "argocd_version" {
  description = "ArgoCD Helm chart version"
  type        = string
  default     = "7.0.0"
}

variable "argocd_domain" {
  description = "Domain for ArgoCD server"
  type        = string
  default     = "argocd.example.com"
}

variable "enable_ingress" {
  description = "Enable Ingress for ArgoCD server"
  type        = bool
  default     = false
}

variable "replica_count" {
  description = "Number of ArgoCD replicas"
  type        = number
  default     = 1
}

variable "server_insecure" {
  description = "Disable HTTPS for ArgoCD server (for testing only)"
  type        = bool
  default     = true
}

variable "dex_enabled" {
  description = "Enable Dex for SSO"
  type        = bool
  default     = false
}

variable "admin_password" {
  description = "ArgoCD admin password"
  type        = string
  sensitive   = true
  default     = ""
}

variable "create_git_secret" {
  description = "Create secret for Git repository credentials"
  type        = bool
  default     = false
}

variable "git_username" {
  description = "Git repository username"
  type        = string
  default     = ""
  sensitive   = true
}

variable "git_password" {
  description = "Git repository password or token"
  type        = string
  default     = ""
  sensitive   = true
}
