output "vpc_id" {
  description = "ID of the provisioned VPC"
  value       = aws_vpc.vpc.id
}

output "vpc_arn" {
  description = "ARN of the provisioned VPC"
  value       = aws_vpc.vpc.arn
}

output "vpc_cidr" {
  description = "IPv4 CIDR block of the VPC"
  value       = aws_vpc.vpc.cidr_block
}

output "availability_zones" {
  description = "Available availability zones in the AWS region"
  value       = data.aws_availability_zones.available.names
}

output "public_subnet_details" {
  description = "Details of the public subnets"
  value = {
    for key, subnet in aws_subnet.public : key => {
      id                = subnet.id
      cidr_block        = subnet.cidr_block
      availability_zone = subnet.availability_zone
    }
  }
}

output "private_subnet_details" {
  description = "Details of the private subnets"
  value = {
    for key, subnet in aws_subnet.private : key => {
      id                = subnet.id
      cidr_block        = subnet.cidr_block
      availability_zone = subnet.availability_zone
    }
  }
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

output "public_route_table_id" {
  description = "ID of the shared public route table"
  value       = aws_route_table.public.id
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value = {
    for key, rt in aws_route_table.private : key => rt.id
  }
}

output "nat_gateway_ids" {
  description = "IDs of the provisioned NAT Gateways"
  value = {
    for key, nat in aws_nat_gateway.nat : key => nat.id
  }
}

output "nat_gateway_public_ips" {
  description = "Public IP addresses of the NAT Gateways"
  value = {
    for key, eip in aws_eip.nat : key => eip.public_ip
  }
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value = {
    for key, subnet in aws_subnet.public : key => subnet.id
  }
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value = {
    for key, subnet in aws_subnet.private : key => subnet.id
  }
}