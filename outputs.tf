output "cluster_id" {
  description = "EKS cluster ID"
  value       = module.eks.cluster_id
}

output "cluster_arn" {
  description = "EKS cluster ARN"
  value       = module.eks.cluster_arn
}

output "cluster_endpoint" {
  description = "EKS cluster endpoint"
  value       = module.eks.cluster_endpoint
}

output "cluster_version" {
  description = "EKS cluster version"
  value       = module.eks.cluster_version
}

output "cluster_security_group_id" {
  description = "Security group ID attached to EKS cluster"
  value       = module.vpc.eks_cluster_security_group_id
}

output "node_group_id" {
  description = "EKS node group ID"
  value       = module.eks.node_group_id
}

output "node_group_arn" {
  description = "EKS node group ARN"
  value       = module.eks.node_group_arn
}

output "node_security_group_id" {
  description = "Security group ID for worker nodes"
  value       = module.vpc.eks_worker_security_group_id
}

output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.vpc.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.vpc.private_subnet_ids
}

output "oidc_provider_arn" {
  description = "OIDC provider ARN for IRSA"
  value       = module.eks.oidc_provider_arn
}

output "configure_kubectl" {
  description = "Command to configure kubectl"
  value       = "aws eks update-kubeconfig --region ${var.aws_region} --name ${module.eks.cluster_id}"
}

# ArgoCD Outputs - Uncomment after enabling ArgoCD module
#output "argocd_namespace" {
#  description = "ArgoCD namespace"
#  value       = module.argocd.namespace
#}
#
#output "argocd_server_url" {
#  description = "ArgoCD server URL"
#  value       = module.argocd.argocd_server_url
#}
#
#output "argocd_admin_username" {
#  description = "ArgoCD admin username"
#  value       = module.argocd.admin_username
#}
#
#output "argocd_access_instructions" {
#  description = "Instructions to access ArgoCD"
#  value       = module.argocd.access_instructions
#}
