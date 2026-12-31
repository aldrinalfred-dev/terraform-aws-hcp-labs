module "networking" {
  source = "../../modules/networking"

  vpc_name           = var.vpc_name
  vpc_cidr           = var.vpc_cidr
  enable_nat_gateway = var.enable_nat_gateway
}