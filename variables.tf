variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-west-2"
}

variable "cluster_name" {
  description = "EKS cluster name"
  type        = string
  default     = "my-eks-cluster"
}

variable "kubernetes_version" {
  description = "Kubernetes version to use for the EKS cluster"
  type        = string
  default     = "1.29"
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "public_subnet_cidrs" {
  description = "CIDR blocks for public subnets"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.2.0/24"]
}

variable "private_subnet_cidrs" {
  description = "CIDR blocks for private subnets"
  type        = list(string)
  default     = ["10.0.10.0/24", "10.0.11.0/24"]
}

variable "desired_size" {
  description = "Desired number of worker nodes"
  type        = number
  default     = 2
}

variable "min_size" {
  description = "Minimum number of worker nodes"
  type        = number
  default     = 2
}

variable "max_size" {
  description = "Maximum number of worker nodes"
  type        = number
  default     = 3
}

variable "instance_types" {
  description = "EC2 instance types for worker nodes"
  type        = list(string)
  default     = ["t3.medium"]
}

variable "disk_size" {
  description = "Disk size in GiB for worker nodes"
  type        = number
  default     = 20
}

variable "cluster_endpoint_public_access_cidrs" {
  description = "List of CIDR blocks that can access the public API server endpoint"
  type        = list(string)
  default     = ["0.0.0.0/0"]
}

variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
  default = {
    Environment = "development"
    Terraform   = "true"
  }
}

# ArgoCD Variables
variable "argocd_namespace" {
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

variable "enable_argocd_ingress" {
  description = "Enable Ingress for ArgoCD server"
  type        = bool
  default     = false
}

variable "argocd_replica_count" {
  description = "Number of ArgoCD server replicas"
  type        = number
  default     = 1
}

variable "argocd_server_insecure" {
  description = "Disable HTTPS for ArgoCD server"
  type        = bool
  default     = true
}

variable "argocd_dex_enabled" {
  description = "Enable Dex for SSO"
  type        = bool
  default     = false
}

variable "argocd_admin_password" {
  description = "ArgoCD admin password"
  type        = string
  sensitive   = true
  default     = "ChangeMe123!"
}

variable "create_argocd_git_secret" {
  description = "Create secret for Git repository credentials"
  type        = bool
  default     = false
}

variable "argocd_git_username" {
  description = "Git repository username for ArgoCD"
  type        = string
  sensitive   = true
  default     = ""
}

variable "argocd_git_password" {
  description = "Git repository password or token for ArgoCD"
  type        = string
  sensitive   = true
  default     = ""
}
