mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dprg-prod-01"
    }
  }
}

run "resource_guard_with_vault_association_plan" {
  command = plan

  module {
    source = "../modules/data_protection/resource_guard"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    resource_group = {
      name     = "rg-bkp"
      location = "westeurope"
    }
    remote_objects = {
      backup_vaults = {
        local = {
          bv1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-bkp/providers/Microsoft.DataProtection/backupVaults/bv1" }
        }
      }
    }
    settings = {
      name = "prod"
      vault_associations = {
        bv1 = {
          backup_vault_key = "bv1"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.resource_guard.resource_type == "azurerm_data_protection_resource_guard" && length(azurerm_data_protection_backup_vault_resource_guard_association.association) == 1
    error_message = "Expected Data Protection Resource Guard and 1 vault association."
  }
}
