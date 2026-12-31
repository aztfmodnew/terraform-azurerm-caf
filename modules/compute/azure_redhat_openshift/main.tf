terraform {
  required_version = ">= 1.8.0"
  required_providers {
    azapi = {
      source = "azure/azapi"
    }
    azurecaf = {
      source  = "aztfmodnew/azurecaf"
      version = ">= 4.1.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 5.0.0"
    }
  }
}