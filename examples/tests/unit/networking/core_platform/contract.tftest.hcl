mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "mock-caf-net"
    }
  }
}

run "virtual_network_modern_features" {
  command = plan

  module {
    source = "../modules/networking/virtual_network"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
      regions       = { region1 = "westeurope" }
      inherit_tags  = false
    }
    client_config                     = { landingzone_key = "local" }
    base_tags                         = false
    tags                              = {}
    diagnostics                       = {}
    network_security_group_definition = {}
    resource_group                    = { name = "rg-net", location = "westeurope", tags = {} }
    settings = {
      vnet = {
        name                           = "vnet-hub"
        address_space                  = ["10.10.0.0/16"]
        private_endpoint_vnet_policies = "Basic"
        flow_timeout_in_minutes        = 10
        encryption = {
          enforcement = "AllowUnencrypted"
        }
      }
      subnets = {
        app = {
          name          = "snet-app"
          cidr          = ["10.10.1.0/24"]
          sharing_scope = "Tenant"
        }
      }
    }
  }

  assert {
    condition     = azurerm_virtual_network.vnet.private_endpoint_vnet_policies == "Basic"
    error_message = "Expected private_endpoint_vnet_policies to be wired on azurerm_virtual_network."
  }

  assert {
    condition     = azurerm_virtual_network.vnet.flow_timeout_in_minutes == 10
    error_message = "Expected flow_timeout_in_minutes to be wired on azurerm_virtual_network."
  }

  assert {
    condition     = azurerm_virtual_network.vnet.encryption[0].enforcement == "AllowUnencrypted"
    error_message = "Expected encryption block to be wired on azurerm_virtual_network."
  }
}

run "firewall_policy_modern_features" {
  command = plan

  module {
    source = "../modules/networking/firewall_policies"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    resource_group = { name = "rg-net", location = "westeurope", tags = {} }
    settings = {
      name                              = "afwp-hub"
      sku                               = "Premium"
      auto_learn_private_ranges_enabled = true
      sql_redirect_allowed              = true
      explicit_proxy = {
        enabled    = true
        http_port  = 8080
        https_port = 8443
      }
      identity = {
        type         = "UserAssigned"
        identity_ids = ["/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-fw"]
      }
      insights = {
        enabled                            = true
        default_log_analytics_workspace_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.OperationalInsights/workspaces/law-hub"
        retention_in_days                  = 30
      }
      tls_certificate = {
        name                = "root-ca"
        key_vault_secret_id = "https://kv-hub.vault.azure.net/secrets/root-ca"
      }
    }
  }

  assert {
    condition     = azurerm_firewall_policy.fwpol.auto_learn_private_ranges_enabled == true
    error_message = "Expected auto_learn_private_ranges_enabled on azurerm_firewall_policy."
  }

  assert {
    condition     = azurerm_firewall_policy.fwpol.sql_redirect_allowed == true
    error_message = "Expected sql_redirect_allowed on azurerm_firewall_policy."
  }

  assert {
    condition     = azurerm_firewall_policy.fwpol.explicit_proxy[0].enabled == true
    error_message = "Expected explicit_proxy block on azurerm_firewall_policy."
  }

  assert {
    condition     = azurerm_firewall_policy.fwpol.identity[0].type == "UserAssigned"
    error_message = "Expected identity block on azurerm_firewall_policy."
  }

  assert {
    condition     = azurerm_firewall_policy.fwpol.tls_certificate[0].name == "root-ca"
    error_message = "Expected tls_certificate block on azurerm_firewall_policy."
  }
}

run "firewall_dns_proxy_enabled" {
  command = plan

  module {
    source = "../modules/networking/firewall"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config       = { landingzone_key = "local" }
    name                = "afw-hub"
    location            = "westeurope"
    resource_group_name = "rg-net"
    base_tags           = {}
    tags                = {}
    diagnostics         = { diagnostics_definition = {} }
    public_ip_addresses = {}
    virtual_networks    = {}
    settings = {
      sku_name          = "AZFW_VNet"
      sku_tier          = "Standard"
      dns_proxy_enabled = true
    }
  }

  assert {
    condition     = azurerm_firewall.fw.dns_proxy_enabled == true
    error_message = "Expected dns_proxy_enabled to be wired on azurerm_firewall."
  }
}

run "private_dns_soa_and_resolution_policy" {
  command = plan

  module {
    source = "../modules/networking/private-dns"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config  = { landingzone_key = "local" }
    base_tags      = false
    resource_group = { name = "rg-dns", location = "westeurope", tags = {} }
    name           = "privatelink.blob.core.windows.net"
    records        = {}
    soa_record = {
      email = "dnsadmin.contoso.com"
      ttl   = 3600
    }
    vnet_links = {
      hub = {
        name                 = "link-hub"
        virtual_network_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/vnet-hub"
        registration_enabled = false
        resolution_policy    = "NxDomainRedirect"
      }
    }
  }

  assert {
    condition     = azurerm_private_dns_zone.private_dns.soa_record[0].email == "dnsadmin.contoso.com"
    error_message = "Expected soa_record block on azurerm_private_dns_zone."
  }

  assert {
    condition     = azurerm_private_dns_zone_virtual_network_link.vnet_links["hub"].resolution_policy == "NxDomainRedirect"
    error_message = "Expected resolution_policy on azurerm_private_dns_zone_virtual_network_link."
  }
}

run "private_endpoint_ip_version_type" {
  command = plan

  module {
    source = "../modules/networking/private_endpoint"
  }

  variables {
    global_settings = {
      prefixes      = []
      suffixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config       = { landingzone_key = "local" }
    base_tags           = false
    resource_group_name = "rg-pe"
    location            = "westeurope"
    name                = "pe-storage"
    subnet_id           = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/vnet-hub/subnets/snet-pe"
    resource_id         = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-pe/providers/Microsoft.Storage/storageAccounts/stmock"
    settings = {
      ip_version_type = "IPv4"
      private_service_connection = {
        name              = "psc-storage"
        subresource_names = ["blob"]
      }
    }
  }

  assert {
    condition     = azurerm_private_endpoint.pep.ip_version_type == "IPv4"
    error_message = "Expected ip_version_type to be wired on azurerm_private_endpoint."
  }
}

run "public_ip_ddos_and_idle_timeout" {
  command = plan

  module {
    source = "../modules/networking/public_ip_addresses"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    base_tags               = false
    diagnostics             = { diagnostics_definition = {} }
    resource_group          = { name = "rg-net", location = "westeurope", tags = {} }
    name                    = "pip-fw"
    sku                     = "Standard"
    allocation_method       = "Static"
    zones                   = ["1", "2", "3"]
    idle_timeout_in_minutes = 15
    ddos_protection_mode    = "Enabled"
    domain_name_label       = "pip-fw-hub"
    domain_name_label_scope = "TenantReuse"
  }

  assert {
    condition     = azurerm_public_ip.pip.idle_timeout_in_minutes == 15
    error_message = "Expected idle_timeout_in_minutes to be wired on azurerm_public_ip."
  }

  assert {
    condition     = azurerm_public_ip.pip.ddos_protection_mode == "Enabled"
    error_message = "Expected ddos_protection_mode to be wired on azurerm_public_ip."
  }

  assert {
    condition     = azurerm_public_ip.pip.domain_name_label_scope == "TenantReuse"
    error_message = "Expected domain_name_label_scope to be wired on azurerm_public_ip."
  }
}

run "public_ip_rejects_invalid_idle_timeout" {
  command = plan

  module {
    source = "../modules/networking/public_ip_addresses"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    base_tags               = false
    diagnostics             = { diagnostics_definition = {} }
    resource_group          = { name = "rg-net", location = "westeurope", tags = {} }
    name                    = "pip-fw-invalid"
    sku                     = "Standard"
    allocation_method       = "Static"
    zones                   = ["1", "2", "3"]
    idle_timeout_in_minutes = 60
  }

  expect_failures = [
    var.idle_timeout_in_minutes,
  ]
}
