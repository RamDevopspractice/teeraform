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
  }
}

provider "aws" {
  region = var.aws_region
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
