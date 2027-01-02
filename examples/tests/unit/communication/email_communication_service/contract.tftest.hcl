mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "ecs-prod-01"
    }
  }
}

run "email_communication_service_full_plan" {
  command = plan

  module {
    source = "../modules/communication/email_communication_service"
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
      name     = "rg-comm"
      location = "westeurope"
    }
    remote_objects = {
      communication_services = {
        local = {
          acs1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-comm/providers/Microsoft.Communication/communicationServices/acs1" }
        }
      }
    }
    settings = {
      name          = "prod"
      data_location = "Europe"
      domains = {
        azure_managed = {
          name              = "AzureManagedDomain"
          domain_management = "AzureManaged"
          sender_usernames = {
            noreply = {
              name         = "DoNotReply"
              display_name = "Platform Notifications"
            }
          }
        }
      }
      communication_service_associations = {
        acs1 = {
          domain_key                = "azure_managed"
          communication_service_key = "acs1"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.ecs.resource_type == "azurerm_email_communication_service" && length(azurerm_email_communication_service_domain.domain) == 1 && length(azurerm_communication_service_email_domain_association.association) == 1
    error_message = "Expected Email Communication Service, domain, sender username, and ACS association."
  }
}
