mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "applb-aks-01"
    }
  }
}

run "application_load_balancer_full_plan" {
  command = plan

  module {
    source = "../modules/networking/application_load_balancer"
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
      name     = "rg-net"
      location = "westeurope"
    }
    remote_objects = {
      vnets = {
        local = {
          spoke1 = {
            subnets = {
              agc = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/spoke1/subnets/agc" }
            }
          }
        }
      }
      application_gateway_waf_policies = {
        local = {
          waf1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf1" }
        }
      }
    }
    settings = {
      name = "aks"
      frontends = {
        fe1 = { name = "public" }
      }
      subnet_associations = {
        snet1 = {
          name       = "agc"
          vnet_key   = "spoke1"
          subnet_key = "agc"
        }
      }
      security_policies = {
        waf1 = {
          name           = "waf"
          waf_policy_key = "waf1"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.alb.resource_type == "azurerm_application_load_balancer" && length(azurerm_application_load_balancer_frontend.frontend) == 1
    error_message = "Expected Application Load Balancer and 1 frontend."
  }

  assert {
    condition     = azurerm_application_load_balancer_subnet_association.subnet_association["snet1"].subnet_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/spoke1/subnets/agc"
    error_message = "Expected subnet association resolved from remote_objects.vnets."
  }

  assert {
    condition     = azurerm_application_load_balancer_security_policy.security_policy["waf1"].web_application_firewall_policy_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf1"
    error_message = "Expected WAF security policy resolved from remote_objects."
  }
}
