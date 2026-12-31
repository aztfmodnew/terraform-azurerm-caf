terraform {
  required_version = ">= 1.8.0"
  required_providers {
    azurecaf = {
      source  = "aztfmodnew/azurecaf"
      version = ">= 4.1.0"
    }
    azurerm = {
      source = "hashicorp/azurerm"
      # 4.46.0 is the first release providing service_side_encryption_enabled and
      # the three machine learning workspace network outbound rule resources.
      version = ">= 5.0.0"
    }
  }
}
