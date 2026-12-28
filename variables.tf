variable "vpc_cidr" {
  type    = string
  default = "10.0.0.0/16"
}

variable "vpc_name" {
  type    = string
  default = "demo-vpc"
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
}