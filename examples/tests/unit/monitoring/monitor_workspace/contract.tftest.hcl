mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "monitorw-prom-01"
    }
  }
}

run "monitor_workspace_plan" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_workspace"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    resource_group = {
      name     = "rg-obs"
      location = "westeurope"
      tags     = { env = "prod" }
    }
    base_tags = true
    settings = {
      name                          = "prom"
      public_network_access_enabled = false
      tags                          = { owner = "platform" }
    }
  }

  assert {
    condition     = azurecaf_name.monitor_workspace.resource_type == "azurerm_monitor_workspace" && azurerm_monitor_workspace.workspace.public_network_access_enabled == false
    error_message = "Expected Managed Prometheus workspace resource_type and private access setting."
  }
}
