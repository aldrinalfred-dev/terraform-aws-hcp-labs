variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      can(regex("/(1[6-9]|20)$", var.vpc_cidr))
    )

    error_message = "The VPC CIDR must be a valid IPv4 CIDR block with a prefix between /16 and /20."
  }
}

variable "vpc_name" {
  type    = string
  default = "demo-vpc"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,62}$", var.vpc_name))
    error_message = "VPC name must be 3-63 characters, start with a lowercase letter, and contain only lowercase letters, numbers and hyphens."
  }
}

variable "project_name" {
  description = "Name of the infrastructure project"
  type        = string
  default     = "terraform-aws-infrastructure"
}

variable "environment" {
  description = "Deployment environment"
  type        = string
  default     = "dev"

  validation {
    condition     = contains(["dev", "staging", "prod"], var.environment)
    error_message = "Environment must be dev, staging, or prod."
  }
}

variable "aws_region" {
  description = "AWS region where infrastructure will be provisioned"
  type        = string
  default     = "ap-southeast-2"
  nullable    = false
}

variable "enable_nat_gateway" {
  description = "Flag to enable or disable NAT Gateway creation"
  type        = bool
  default     = false
}