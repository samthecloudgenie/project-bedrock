output "eks_cluster_name" {
  value = module.eks.cluster_name
}

output "eks_cluster_endpoint" {
  value = module.eks.cluster_endpoint
}

output "eks_cluster_oidc_provider" {
  value = module.eks.oidc_provider_arn
}

output "developer_aws_access_key_id" {
  value       = aws_iam_access_key.dev_ro_key.id
  description = "Access Key ID for developer user (store securely)"
  sensitive   = false
}

output "developer_aws_secret_access_key" {
  value       = aws_iam_access_key.dev_ro_key.secret
  description = "Secret Access Key (copy to secure store immediately!)"
  sensitive   = true
}
