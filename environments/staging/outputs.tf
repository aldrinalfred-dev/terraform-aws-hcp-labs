output "vpc_id" {
  description = "ID of the VPC"
  value       = module.networking.vpc_id
}

output "vpc_arn" {
  description = "ARN of the VPC"
  value       = module.networking.vpc_arn
}

output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = module.networking.vpc_cidr
}

output "aws_region" {
  description = "Current AWS region"
  value       = data.aws_region.current.region
}

output "availability_zones" {
  description = "Available AWS Availability Zones"
  value       = module.networking.availability_zones
}

output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = module.networking.public_subnet_ids
}

output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = module.networking.private_subnet_ids
}

output "public_subnet_details" {
  description = "Details of the public subnets"
  value       = module.networking.public_subnet_details
}

output "private_subnet_details" {
  description = "Details of the private subnets"
  value       = module.networking.private_subnet_details
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.public_route_table_id
}

output "private_route_table_ids" {
  description = "IDs of the private route tables"
  value       = module.networking.private_route_table_ids
}

output "nat_gateway_ids" {
  description = "IDs of the NAT Gateways"
  value       = module.networking.nat_gateway_ids
}

output "nat_gateway_public_ips" {
  description = "Public IP addresses of the NAT Gateways"
  value       = module.networking.nat_gateway_public_ips
}

output "management_security_group_id" {
  description = "ID of the management security group"
  value       = module.security.management_security_group_id
}

output "internal_security_group_id" {
  description = "ID of the internal security group"
  value       = module.security.internal_security_group_id
}