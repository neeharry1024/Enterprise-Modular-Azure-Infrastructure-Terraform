locals {

  environment = "prod"

  common_tags = {
    Environment = "prod"
    Project     = "Enterprise"
    ManagedBy   = "Terraform"
  }

}
