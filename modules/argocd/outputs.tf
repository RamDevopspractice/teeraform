output "namespace" {
  description = "ArgoCD namespace"
  value       = kubernetes_namespace.argocd.metadata[0].name
}

output "argocd_server_url" {
  description = "ArgoCD server URL"
  value       = "https://${var.argocd_domain}" 
}

output "admin_username" {
  description = "ArgoCD admin username"
  value       = "admin"
}

output "helm_release_name" {
  description = "Helm release name"
  value       = helm_release.argocd.name
}

output "helm_release_status" {
  description = "Helm release status"
  value       = helm_release.argocd.status
}

output "argocd_version" {
  description = "Installed ArgoCD version"
  value       = var.argocd_version
}

output "access_instructions" {
  description = "Instructions to access ArgoCD"
  value       = <<-EOT
    1. Port-forward to ArgoCD server:
       kubectl port-forward -n ${kubernetes_namespace.argocd.metadata[0].name} svc/argocd-server 8080:443
    
    2. Access ArgoCD UI:
       http://localhost:8080
    
    3. Login with:
       Username: admin
       Password: (use the admin_password variable)
    
    4. For production, configure ingress and use proper DNS
  EOT
}
