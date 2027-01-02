mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "aksfm-prod-01"
    }
  }
}

run "fleet_manager_with_member_plan" {
  command = plan

  module {
    source = "../modules/compute/kubernetes_fleet_manager"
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
      name     = "rg-aks"
      location = "westeurope"
    }
    remote_objects = {
      aks_clusters = {
        local = {
          aks1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-aks/providers/Microsoft.ContainerService/managedClusters/aks1" }
        }
      }
    }
    settings = {
      name = "prod"
      members = {
        aks1 = {
          name            = "aks1"
          aks_cluster_key = "aks1"
          group           = "canary"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.fleet.resource_type == "azurerm_kubernetes_fleet_manager" && azurerm_kubernetes_fleet_manager.fleet.location == "westeurope"
    error_message = "Expected Kubernetes Fleet Manager azurecaf_name resource_type and location."
  }

  assert {
    condition     = azurerm_kubernetes_fleet_member.member["aks1"].group == "canary"
    error_message = "Expected Fleet member attached with group=canary."
  }
}
