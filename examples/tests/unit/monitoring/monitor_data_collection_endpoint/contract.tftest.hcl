mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dce-obs-01"
    }
  }
}

run "dce_basic_plan" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_data_collection_endpoint"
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
      name                          = "obs"
      kind                          = "Linux"
      description                   = "Primary DCE"
      public_network_access_enabled = false
      tags                          = { tier = "platform" }
    }
  }

  assert {
    condition     = azurecaf_name.dce.resource_type == "azurerm_monitor_data_collection_endpoint" && azurecaf_name.dce.name == "obs"
    error_message = "Expected azurecaf_name resource_type and name for DCE."
  }

  assert {
    condition     = azurerm_monitor_data_collection_endpoint.dce.kind == "Linux" && azurerm_monitor_data_collection_endpoint.dce.public_network_access_enabled == false
    error_message = "Expected kind=Linux and public_network_access_enabled=false."
  }
}

run "dce_invalid_kind_rejected" {
  command = plan

  module {
    source = "../modules/monitoring/monitor_data_collection_endpoint"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
    }
    resource_group = {
      name     = "rg-obs"
      location = "westeurope"
    }
    settings = {
      name = "obs"
      kind = "InvalidOS"
    }
  }

  expect_failures = [var.settings]
}
