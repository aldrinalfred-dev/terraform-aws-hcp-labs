resource "aws_security_group" "management" {
  name        = "${var.environment}-management-sg"
  description = "Security group for SSM-managed resources"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.environment}-management-sg"
  }
}

resource "aws_security_group" "internal" {
  name        = "${var.environment}-internal-sg"
  description = "Security group for internal resources"
  vpc_id      = var.vpc_id

  tags = {
    Name = "${var.environment}-internal-sg"
  }
}

resource "aws_vpc_security_group_egress_rule" "management_https" {
  security_group_id = aws_security_group.management.id
  description       = "Allow outbound HTTPS traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "internal_https" {
  security_group_id = aws_security_group.internal.id
  description       = "Allow HTTPS from management security group"

  referenced_security_group_id = aws_security_group.management.id

  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_egress_rule" "internal_https" {
  security_group_id = aws_security_group.internal.id
  description       = "Allow outbound HTTPS traffic"

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 443
  to_port     = 443
  ip_protocol = "tcp"
}