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

output "aws_region" {
  description = "AWS region used by the provider"
  value       = data.aws_region.current.region
}

output "availability_zones" {
  description = "Available availability zones in the AWS region"
  value       = data.aws_availability_zones.available.names
}