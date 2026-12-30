# Terraform AWS Infrastructure

A personal project to improve my hands-on experience with Terraform and AWS infrastructure provisioning. The main focus is to explore Terraform best practices and build reusable, scalable and maintainable infrastructure.

## Current Infrastructure

- AWS VPC with public and private subnets across two Availability Zones.
- Internet Gateway and route table configurations.
- Optional NAT Gateway provisioning.
- Centralised resource tagging.
- Remote state management using HCP Terraform.
- Reusable networking module.

## Terraform Concepts Implemented

- Input variables, locals and outputs.
- Dynamic resource creation using `for_each`.
- Conditional resource provisioning.
- Resource dependencies.
- Variable validation and check blocks.
- Dynamic CIDR allocation.
- Reusable modules and module composition.
- Provider inheritance.
- State migration using `moved` blocks without recreating existing infrastructure.

## Technologies Used

- Terraform
- AWS
- HCP Terraform
- Git and GitHub

## Deployment

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

NAT Gateways are disabled by default to minimise AWS costs.

This is an ongoing project that I will continue to improve as I explore more Terraform and AWS concepts.
