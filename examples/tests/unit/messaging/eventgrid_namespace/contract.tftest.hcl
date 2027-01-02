mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "evgns-core-01"
    }
  }
}

run "eventgrid_namespace_with_topic_and_identity" {
  command = plan

  module {
    source = "../modules/messaging/eventgrid_namespace"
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
      name     = "rg-msg"
      location = "westeurope"
    }
    remote_objects = {
      managed_identities = {
        local = {
          mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-msg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mi1" }
        }
      }
      diagnostics = {}
    }
    settings = {
      name                  = "core"
      sku                   = "Standard"
      capacity              = 2
      public_network_access = "Disabled"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1"]
      }
      topics = {
        orders = {
          name                    = "orders"
          event_retention_in_days = 7
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.egns.resource_type == "azurerm_eventgrid_namespace" && azurerm_eventgrid_namespace.namespace.public_network_access == "Disabled" && azurerm_eventgrid_namespace.namespace.identity[0].type == "UserAssigned"
    error_message = "Expected Event Grid Namespace with private access and UserAssigned identity."
  }

  assert {
    condition     = azurerm_eventgrid_namespace_topic.topic["orders"].event_retention_in_days == 7
    error_message = "Expected Event Grid Namespace topic with 7-day retention."
  }
}
