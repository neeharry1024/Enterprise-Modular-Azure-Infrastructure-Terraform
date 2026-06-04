terraform {
  required_version = ">=1.5"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~>4.0"
    }
  }
}

provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "enterprise-prod-rg"
  location = "Central India"

  tags = local.common_tags
}

module "network" {

  source = "../../modules/network"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  vnet_name     = "prod-vnet"
  address_space = "10.0.0.0/16"
  subnet_name   = "app-subnet"
  subnet_prefix = "10.0.1.0/24"
}


module "security" {

  source = "../../modules/security"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  subnet_id = module.network.subnet_id
}


module "storage" {

  source = "../../modules/storage"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

module "monitoring" {

  source = "../../modules/monitoring"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

module "vm" {

  source = "../../modules/vm"

  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location

  subnet_id = module.network.subnet_id
}


