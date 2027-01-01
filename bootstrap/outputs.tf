output "oidc_provider_arn" {
  description = "ARN of the HCP Terraform OIDC identity provider"
  value       = aws_iam_openid_connect_provider.hcp_terraform.arn
}

output "hcp_terraform_role_arns" {
  description = "IAM role ARNs for HCP Terraform workspaces"

  value = {
    for key, role in aws_iam_role.hcp_terraform :
    key => role.arn
  }
}