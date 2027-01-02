mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "aif-hub-01"
    }
  }
}

run "ai_foundry_hub_and_project_plan" {
  command = plan

  module {
    source = "../modules/cognitive_services/ai_foundry"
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
      name     = "rg-ai"
      location = "swedencentral"
    }
    remote_objects = {
      keyvaults = {
        local = {
          kv1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ai/providers/Microsoft.KeyVault/vaults/kv1" }
        }
      }
      storage_accounts = {
        local = {
          st1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ai/providers/Microsoft.Storage/storageAccounts/st1" }
        }
      }
      managed_identities = {
        local = {
          mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-ai/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mi1" }
        }
      }
      diagnostics = {}
    }
    settings = {
      name                  = "hub"
      key_vault_key         = "kv1"
      storage_account_key   = "st1"
      public_network_access = "Disabled"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1"]
      }
      projects = {
        p1 = {
          name          = "copilot"
          friendly_name = "Copilot Project"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.aif.resource_type == "azurerm_ai_foundry" && azurerm_ai_foundry.hub.public_network_access == "Disabled"
    error_message = "Expected AI Foundry Hub with Disabled public network access."
  }

  assert {
    condition     = length(azurerm_ai_foundry_project.project) == 1
    error_message = "Expected 1 AI Foundry Project attached to hub."
  }
}
