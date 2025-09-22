output "cluster_name" {
  description = "EKS cluster name"
  value       = module.lovevery_eks.cluster_name
}

output "cluster_arn" {
  description = "EKS cluster ARN"
  value       = module.lovevery_eks.cluster_arn
}

output "cluster_endpoint" {
  description = "EKS cluster API endpoint"
  value       = module.lovevery_eks.cluster_endpoint
}

output "cluster_certificate_authority_data" {
  description = "Base64-encoded cluster CA"
  value       = module.lovevery_eks.cluster_certificate_authority_data
}

output "oidc_provider_arn" {
  description = "OIDC provider ARN (for IRSA)"
  value       = module.lovevery_eks.oidc_provider_arn
}

output "eks_managed_node_group_arns" {
  description = "ARNs of EKS managed node groups"
  value       = module.lovevery_eks.eks_managed_node_group_arns
}
