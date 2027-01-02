mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "faflex-api-01"
    }
  }
}

run "flex_consumption_function_app_plan" {
  command = plan

  module {
    source = "../modules/webapps/function_app_flex_consumption"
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
      name     = "rg-func"
      location = "westeurope"
    }
    remote_objects = {
      service_plans = {
        local = {
          fc1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-func/providers/Microsoft.Web/serverFarms/fc1" }
        }
      }
      managed_identities = {
        local = {
          mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-func/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mi1" }
        }
      }
      diagnostics = {}
    }
    settings = {
      name                          = "api"
      service_plan_key              = "fc1"
      storage_container_type        = "blobContainer"
      storage_container_endpoint    = "https://stfunc01.blob.core.windows.net/deployments"
      storage_authentication_type   = "SystemAssignedIdentity"
      runtime_name                  = "python"
      runtime_version               = "3.12"
      instance_memory_in_mb         = 2048
      maximum_instance_count        = 100
      https_only                    = true
      public_network_access_enabled = false
      identity = {
        type                  = "SystemAssigned, UserAssigned"
        managed_identity_keys = ["mi1"]
      }
      always_ready = [
        {
          name           = "http"
          instance_count = 1
        }
      ]
    }
  }

  assert {
    condition     = azurecaf_name.faflex.resource_type == "azurerm_function_app_flex_consumption" && azurerm_function_app_flex_consumption.func.runtime_name == "python" && azurerm_function_app_flex_consumption.func.instance_memory_in_mb == 2048
    error_message = "Expected Flex Consumption Function App with python 3.12 runtime and 2048 MB memory."
  }
}
