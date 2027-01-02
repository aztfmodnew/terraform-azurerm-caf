mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "nmip-corp-01"
    }
  }
}

run "ipam_pool_and_static_cidr_plan" {
  command = plan

  module {
    source = "../modules/networking/network_manager_ipam_pool"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    location      = "westeurope"
    remote_objects = {
      network_managers = {
        local = {
          avnm1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/networkManagers/avnm1" }
        }
      }
    }
    settings = {
      name                = "corp"
      network_manager_key = "avnm1"
      address_prefixes    = ["10.0.0.0/8"]
      display_name        = "Corporate-Root-Pool"
      static_cidrs = {
        reserved = {
          name             = "onprem"
          address_prefixes = ["10.250.0.0/16"]
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.ipam_pool.resource_type == "azurerm_network_manager_ipam_pool" && azurerm_network_manager_ipam_pool.ipam_pool.network_manager_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/networkManagers/avnm1"
    error_message = "Expected IPAM pool azurecaf_name and resolved network_manager_id."
  }

  assert {
    condition     = length(azurerm_network_manager_ipam_pool_static_cidr.static_cidr) == 1
    error_message = "Expected 1 static CIDR reservation."
  }
}

run "ipam_pool_missing_manager_rejected" {
  command = plan

  module {
    source = "../modules/networking/network_manager_ipam_pool"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
    }
    location = "westeurope"
    settings = {
      name             = "bad"
      address_prefixes = ["10.0.0.0/16"]
    }
  }

  expect_failures = [var.settings]
}
