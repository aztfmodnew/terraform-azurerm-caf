terraform {
  required_version = ">= 1.8.0"
  required_providers {
    azurecaf = {
      source  = "aztfmodnew/azurecaf"
      version = ">= 4.1.0"
    }
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 5.0.0"
    }
    local = {
      source  = "hashicorp/local"
      version = ">=2.1.0"
    }
    time = {
      source  = "hashicorp/time"
      version = ">=0.7.0"
    }
  }
}