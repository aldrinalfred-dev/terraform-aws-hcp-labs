resource "aws_iam_openid_connect_provider" "hcp_terraform" {
  url = "https://app.terraform.io"

  client_id_list = [
    "aws.workload.identity"
  ]

  tags = {
    Name = "hcp-terraform-oidc"
  }
}