terraform {
  required_version = ">= 1.12.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
  cloud {

    organization = "aldrin-iac-lab"

    workspaces {
      name = "AWS"
    }
  }
}

provider "aws" {
  region = "ap-southeast-2"
  default_tags {
    tags = local.common_tags
  }
}

