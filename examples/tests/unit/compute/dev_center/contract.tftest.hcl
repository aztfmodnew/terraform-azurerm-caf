mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "dc-eng-01"
    }
  }
}

run "dev_center_full_plan" {
  command = plan

  module {
    source = "../modules/compute/dev_center"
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
      name     = "rg-devbox"
      location = "westeurope"
    }
    remote_objects = {
      vnets = {
        local = {
          spoke1 = {
            subnets = {
              devbox = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/spoke1/subnets/devbox" }
            }
          }
        }
      }
      managed_identities     = {}
      shared_image_galleries = {}
    }
    settings = {
      name = "eng"
      identity = {
        type = "SystemAssigned"
      }
      network_connections = {
        nc1 = {
          name             = "nc1"
          domain_join_type = "AzureADJoin"
          vnet_key         = "spoke1"
          subnet_key       = "devbox"
        }
      }
      attached_networks = {
        an1 = {
          name                   = "an1"
          network_connection_key = "nc1"
        }
      }
      dev_box_definitions = {
        win11 = {
          name               = "win11"
          image_reference_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-devbox/providers/Microsoft.DevCenter/devCenters/dc-eng-01/galleries/default/images/microsoftvisualstudio_visualstudioplustools_vs-2022-ent-general-win11-m365-gen2"
          sku_name           = "general_i_8c32gb256ssd_v2"
        }
      }
      environment_types = {
        dev = { name = "dev" }
      }
      projects = {
        app1 = {
          name                       = "app1"
          maximum_dev_boxes_per_user = 2
        }
      }
      project_pools = {
        pool1 = {
          name                        = "pool1"
          project_key                 = "app1"
          dev_box_definition_key      = "win11"
          attached_network_key        = "an1"
          local_administrator_enabled = false
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.dev_center.resource_type == "azurerm_dev_center" && length(azurerm_dev_center_project.project) == 1 && length(azurerm_dev_center_project_pool.pool) == 1
    error_message = "Expected Dev Center, project, and Dev Box project pool."
  }
}
