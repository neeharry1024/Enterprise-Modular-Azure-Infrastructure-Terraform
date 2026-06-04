locals {

  environment = "dev"

  common_tags = {
    Environment = local.environment
    Project     = "Enterprise"
    ManagedBy   = "Terraform"
  }
}
