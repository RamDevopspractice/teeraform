terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
    tls = {
      source  = "hashicorp/tls"
      version = "~> 4.0"
    }
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.20"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.10"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# Configure Kubernetes provider
provider "kubernetes" {
  host                   = module.eks.cluster_endpoint
  cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
  token                  = data.aws_eks_cluster_auth.cluster.token
}

# Configure Helm provider
provider "helm" {
  kubernetes {
    host                   = module.eks.cluster_endpoint
    cluster_ca_certificate = base64decode(data.aws_eks_cluster.cluster.certificate_authority[0].data)
    token                  = data.aws_eks_cluster_auth.cluster.token
  }
}

# Get EKS cluster data
data "aws_eks_cluster" "cluster" {
  name = module.eks.cluster_id
}

# Get EKS cluster auth token
data "aws_eks_cluster_auth" "cluster" {
  name = module.eks.cluster_id
}

# VPC Module
module "vpc" {
  source = "./modules/vpc"

  cluster_name          = var.cluster_name
  vpc_cidr              = var.vpc_cidr
  public_subnet_cidrs   = var.public_subnet_cidrs
  private_subnet_cidrs  = var.private_subnet_cidrs
  common_tags           = var.common_tags
}

# IAM Module
module "iam" {
  source = "./modules/iam"

  cluster_name = var.cluster_name
  common_tags  = var.common_tags
}

# EKS Module
module "eks" {
  source = "./modules/eks"

  cluster_name                            = var.cluster_name
  kubernetes_version                      = var.kubernetes_version
  eks_cluster_role_arn                    = module.iam.eks_cluster_role_arn
  eks_node_role_arn                       = module.iam.eks_node_role_arn
  subnet_ids                              = module.vpc.all_subnet_ids
  private_subnet_ids                      = module.vpc.private_subnet_ids
  eks_cluster_security_group_id           = module.vpc.eks_cluster_security_group_id
  desired_size                            = var.desired_size
  min_size                                = var.min_size
  max_size                                = var.max_size
  instance_types                          = var.instance_types
  disk_size                               = var.disk_size
  cluster_endpoint_public_access_cidrs    = var.cluster_endpoint_public_access_cidrs
  common_tags                             = var.common_tags

  depends_on = [module.vpc, module.iam]
}

# ArgoCD Module - Deploy after EKS cluster is stable
module "argocd" {
  source = "./modules/argocd"

  namespace              = var.argocd_namespace
  argocd_version         = var.argocd_version
  argocd_domain          = var.argocd_domain
  enable_ingress         = var.enable_argocd_ingress
  replica_count          = var.argocd_replica_count
  server_insecure        = var.argocd_server_insecure
  dex_enabled            = var.argocd_dex_enabled
  admin_password         = var.argocd_admin_password
  create_git_secret      = var.create_argocd_git_secret
  git_username           = var.argocd_git_username
  git_password           = var.argocd_git_password

  depends_on = [module.eks]
}
