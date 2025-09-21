terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">=3.0.0"
    }
  }
}

provider "azurerm" {
  features {}
  subscription_id = "d1f81b94-f877-4350-b96a-bb8c397990ad"
  tenant_id       = "2602dcb7-8276-46e6-b825-e0ef29c05550"
}

# Call Resource Group module
module "rg" {
  source      = "./modules/resource-group"
  rg_name     = var.rg_name
  rg_location = var.rg_location
}

# Call Storage Account module
module "storage" {
  source      = "./modules/storage-account"
  sa_name     = var.sa_name
  rg_name     = module.rg.rg_name
  rg_location = module.rg.rg_location
}
