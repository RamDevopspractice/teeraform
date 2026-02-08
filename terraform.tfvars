aws_region                        = "us-west-2"
cluster_name                      = "my-eks-cluster"
kubernetes_version                = "1.29"
vpc_cidr                           = "10.0.0.0/16"
public_subnet_cidrs               = ["10.0.1.0/24", "10.0.2.0/24"]
private_subnet_cidrs              = ["10.0.10.0/24", "10.0.11.0/24"]
desired_size                       = 4
min_size                           = 4
max_size                           = 4
instance_types                     = ["t3.micro"]
disk_size                          = 20
cluster_endpoint_public_access_cidrs = ["0.0.0.0/0"]

common_tags = {
  Environment = "development"
  Project     = "eks-cluster"
  Terraform   = "true"
  CreatedAt   = "2026-02-01"
}

# ArgoCD Configuration
argocd_namespace          = "argocd"
argocd_version            = "7.0.0"
argocd_domain             = "argocd.example.com"
enable_argocd_ingress     = false
argocd_replica_count      = 1
argocd_server_insecure    = true
argocd_dex_enabled        = false
argocd_admin_password     = "ChangeMe123!"
create_argocd_git_secret  = false
argocd_git_username       = ""
argocd_git_password       = ""
