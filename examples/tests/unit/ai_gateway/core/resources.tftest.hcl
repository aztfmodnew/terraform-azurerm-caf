mock_provider "azurerm" {
  mock_resource "azurerm_api_management" {
    override_during = plan
    defaults = {
      gateway_url          = "https://apim-ai-gateway-core-e5f6.azure-api.net"
      private_ip_addresses = ["10.40.2.5"]
    }
  }
}
mock_provider "azurerm" {
  alias = "vhub"
}
mock_provider "azuread" {}
mock_provider "azapi" {}
mock_provider "external" {}
mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = { result = "apim-ai-gateway-core-e5f6" }
  }
}

run "account_root_backend_resource" {
  command = plan
  module {
    source = "../modules/apim/api_management_ai_backend"
  }
  variables {
    global_settings = merge(var.global_settings, {
      prefixes = [], passthrough = false, use_slug = true
    })
    client_config = { landingzone_key = "local" }
    settings      = var.api_management_ai_backend.foundry
    remote_objects = {
      api_management = {
        local = {
          ai_gateway = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ApiManagement/service/gateway"
          }
        }
      }
      ai_services = {
        local = { foundry = { endpoint = "https://foundry.example.invalid" } }
      }
      managed_identities = {
        local = { gateway = { client_id = "00000000-0000-0000-0000-000000000003" } }
      }
      resource_groups = {
        local = { ai_gateway = { name = "ai-gateway" } }
      }
    }
  }
  assert {
    condition = (
      azapi_resource.resource.body.properties.url == "https://foundry.example.invalid/" &&
      output.url == azapi_resource.resource.body.properties.url
    )
    error_message = "The backend resource must use the account root, not append a second /openai."
  }
}

run "public_operation_and_effective_backend_path" {
  command = plan
  module {
    source = "../modules/apim/api_management_api_operation"
  }
  variables {
    global_settings     = var.global_settings
    client_config       = { landingzone_key = "local" }
    settings            = var.api_management_api_operation.chat_completions
    api_name            = "chat"
    api_management_name = "apim-ai-gateway-core-e5f6"
    resource_group_name = "ai-gateway"
  }
  assert {
    condition = (
      azurerm_api_management_api_operation.apim.method == "POST" &&
      azurerm_api_management_api_operation.apim.url_template == "/openai/deployments/{deployment}/chat/completions" &&
      "${trimsuffix(run.account_root_backend_resource.url, "/")}${azurerm_api_management_api_operation.apim.url_template}" ==
      "https://foundry.example.invalid/openai/deployments/{deployment}/chat/completions"
    )
    error_message = "Keep the public operation route and forward /openai exactly once to the configured backend."
  }
}

run "internal_apim_resource_uses_dedicated_subnet" {
  command = plan
  module {
    source = "../modules/apim/api_management"
  }
  variables {
    global_settings = merge(var.global_settings, {
      prefixes = [], passthrough = false, use_slug = true
    })
    client_config  = { landingzone_key = "local" }
    settings       = var.api_management.ai_gateway
    resource_group = { name = "ai-gateway", location = "westeurope" }
    base_tags      = false
    vnets = {
      local = {
        ai_gateway = {
          subnets = {
            gateway = {
              id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Network/virtualNetworks/ai-gateway/subnets/gateway"
            }
          }
        }
      }
    }
    remote_objects = {
      managed_identities = {
        local = {
          gateway = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.ManagedIdentity/userAssignedIdentities/gateway"
          }
        }
      }
    }
  }
  assert {
    condition = (
      azurerm_api_management.apim.sku_name == "Developer_1" &&
      azurerm_api_management.apim.virtual_network_type == "Internal" &&
      one(azurerm_api_management.apim.virtual_network_configuration).subnet_id ==
      "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Network/virtualNetworks/ai-gateway/subnets/gateway" &&
      azurerm_api_management.apim.public_network_access_enabled &&
      one(azurerm_api_management.apim.identity).type == "SystemAssigned, UserAssigned" &&
      length(module.private_endpoint) == 0
    )
    error_message = "The dev/test-only, no-SLA Developer gateway must use internal injection in the dedicated subnet, not a gateway private endpoint."
  }
}

