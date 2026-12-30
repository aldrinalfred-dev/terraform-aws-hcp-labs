variable "vpc_name" {
  description = "Name of the VPC"
  type        = string

  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,62}$", var.vpc_name))
    error_message = "The VPC name must contain 3 to 63 lowercase alphanumeric characters or hyphens and start with a letter."
  }
}

variable "vpc_cidr" {
  description = "IPv4 CIDR block for the VPC"
  type        = string

  validation {
    condition = (
      can(cidrnetmask(var.vpc_cidr)) &&
      can(regex("/(1[6-9]|20)$", var.vpc_cidr))
    )

    error_message = "The VPC CIDR must have a valid IPv4 prefix between /16 and /20."
  }
}

variable "enable_nat_gateway" {
  description = "Whether to provision NAT Gateways"
  type        = bool
  default     = false
}