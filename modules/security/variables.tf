variable "vpc_id" {
  description = "ID of the VPC in which security groups will be created"
  type        = string
  nullable    = false
}

variable "environment" {
  description = "Environment associated with the security groups"
  type        = string

  validation {
    condition = contains(
      ["dev", "staging", "prod"],
      var.environment
    )
    error_message = "Environment must be dev, staging or prod."
  }
}