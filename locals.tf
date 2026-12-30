locals {
  common_tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

  public_subnets = {
    public-1 = 1
    public-2 = 2
  }

  private_subnets = {
    private-1 = 1
    private-2 = 2
  }
}