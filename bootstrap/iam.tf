resource "aws_iam_role" "hcp_terraform" {
  for_each = local.workspaces

  name = "hcp-terraform-${each.key}"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Federated = aws_iam_openid_connect_provider.hcp_terraform.arn
        }

        Action = "sts:AssumeRoleWithWebIdentity"

        Condition = {
          StringEquals = {
            "app.terraform.io:aud" = "aws.workload.identity"
          }

          StringLike = {
            "app.terraform.io:sub" = "organization:${var.hcp_organization}:project:${var.hcp_project}:workspace:${each.value}:run_phase:*"
          }
        }
      }
    ]
  })

  tags = {
    Name        = "hcp-terraform-${each.key}"
    Environment = each.key
  }
}

resource "aws_iam_role_policy_attachment" "networking" {
  for_each = aws_iam_role.hcp_terraform

  role       = each.value.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonVPCFullAccess"
}