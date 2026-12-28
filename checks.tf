check "vpc_dns_enabled" {
  assert {
    condition = aws_vpc.vpc.enable_dns_support == true

    error_message = "DNS support is disabled for this VPC!"
  }
}