mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dcra-vm-01"
    }
  }
}

run "dcra_rule_association" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_data_collection_rule_association"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    remote_objects = {
      monitor_data_collection_rules = {
        local = {
          dcr1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionRules/dcr1" }
        }
      }
    }
    settings = {
      name                     = "vm01"
      target_resource_id       = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app/providers/Microsoft.Compute/virtualMachines/vm01"
      data_collection_rule_key = "dcr1"
    }
  }

  assert {
    condition     = azurecaf_name.dcra[0].resource_type == "azurerm_monitor_data_collection_rule_association" && azurerm_monitor_data_collection_rule_association.dcra.data_collection_rule_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionRules/dcr1"
    error_message = "Expected DCR association azurecaf_name resource_type and resolved rule ID."
  }
}

run "dcra_both_dcr_and_dce_rejected" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_data_collection_rule_association"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
    }
    settings = {
      target_resource_id          = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-app/providers/Microsoft.Compute/virtualMachines/vm01"
      data_collection_rule_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionRules/dcr1"
      data_collection_endpoint_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-obs/providers/Microsoft.Insights/dataCollectionEndpoints/dce1"
    }
  }

  expect_failures = [var.settings]
}
