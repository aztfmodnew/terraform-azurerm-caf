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
# No plan-time overrides: the real APIM resource's computed IPs stay unknown.
mock_provider "azurerm" {
  alias = "computed"
}
mock_provider "azuread" {}
mock_provider "azapi" {}
mock_provider "external" {}
mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    override_during = plan
    defaults        = { result = "apim-ai-gateway-core-e5f6" }
  }
}

variables {
  client_config = {
    landingzone_key         = "local"
    subscription_id         = "00000000-0000-0000-0000-000000000000"
    tenant_id               = "00000000-0000-0000-0000-000000000000"
    logged_user_objectId    = "00000000-0000-0000-0000-000000000000"
    logged_aad_app_objectId = "00000000-0000-0000-0000-000000000000"
  }
  global_settings = {
    default_region = "region1"
    regions        = { region1 = "westeurope" }
    random_length  = 4
    passthrough    = false
  }
  resource_groups = {
    gateway = { name = "ai-gateway", region = "region1" }
  }
  remote_objects = {
    vnets = {
      shared = {
        clients = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.Network/virtualNetworks/clients"
        }
      }
    }
  }
  apim = {
    api_management = {
      gateway = {
        name                 = "ai-gateway"
        publisher_name       = "Mock publisher"
        publisher_email      = "owner@example.invalid"
        sku_name             = "Developer_1"
        resource_group       = { key = "gateway" }
        virtual_network_type = "Internal"
        virtual_network_configuration = {
          subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Network/virtualNetworks/ai-gateway/subnets/gateway"
        }
        internal_gateway_private_dns = {
          ttl = null
          vnet_links = {
            direct = {
              virtual_network_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.Network/virtualNetworks/direct"
              vnet_key           = "must-not-resolve"
              lz_key             = "missing"
            }
            remote = { vnet_key = "clients", lz_key = "shared" }
          }
        }
      }
    }
  }
}

run "service_host_dns_resources_and_link_precedence" {
  command = plan
  module {
    source = "../"
  }
  override_resource {
    target          = module.api_management_internal_gateway_dns["gateway"].azurerm_private_dns_zone.private_dns
    override_during = plan
    values = {
      id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/ai-gateway/providers/Microsoft.Network/privateDnsZones/apim-ai-gateway-core-e5f6.azure-api.net"
    }
  }
  assert {
    condition = (
      module.api_management_internal_gateway_dns["gateway"].name ==
      trimprefix(module.api_management["gateway"].gateway_url, "https://") &&
      module.api_management_internal_gateway_dns["gateway"].name == "apim-ai-gateway-core-e5f6.azure-api.net" &&
      module.api_management_internal_gateway_dns["gateway"].resource_group_name ==
      module.api_management["gateway"].resource_group_name &&
      output.api_management_internal_gateway_dns["gateway"].name == "@" &&
      output.api_management_internal_gateway_dns["gateway"].private_dns_zone_id ==
      module.api_management_internal_gateway_dns["gateway"].id &&
      tolist(output.api_management_internal_gateway_dns["gateway"].records) ==
      tolist(module.api_management["gateway"].private_ip_addresses) &&
      output.api_management_internal_gateway_dns["gateway"].ttl == 300
    )
    error_message = "The actual zone and apex A record must resolve only the generated gateway hostname to its private IPs, without duplicating the hostname."
  }
  assert {
    condition = (
      local.api_management_internal_gateway_dns_links["gateway"]["direct"].virtual_network_id ==
      "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.Network/virtualNetworks/direct" &&
      local.api_management_internal_gateway_dns_links["gateway"]["remote"].virtual_network_id ==
      "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/shared/providers/Microsoft.Network/virtualNetworks/clients" &&
      alltrue([
        for link in local.api_management_internal_gateway_dns_links["gateway"] :
        link.registration_enabled == false
      ])
    )
    error_message = "DNS links must use the generated host zone, prefer direct VNet IDs, support remote keys, and disable auto-registration."
  }
}

run "static_apex_key_with_unknown_apim_private_ips" {
  command = plan
  module {
    source = "../"
  }
  providers = {
    azurerm = azurerm.computed
  }
  assert {
    condition = (
      keys(module.api_management_internal_gateway_dns["gateway"].a) == ["gateway"] &&
      output.api_management_internal_gateway_dns["gateway"].name == "@" &&
      output.api_management_internal_gateway_dns["gateway"].ttl == 300
    )
    error_message = "The shared DNS module must enumerate the static apex key while APIM private IPs remain computed and unknown."
  }
}
