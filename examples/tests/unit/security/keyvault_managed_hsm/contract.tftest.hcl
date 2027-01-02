mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "kvmhsm-core-01"
    }
  }
}

run "keyvault_managed_hsm_plan" {
  command = plan

  module {
    source = "../modules/security/keyvault_managed_hsm"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = {
      landingzone_key = "local"
      tenant_id       = "00000000-0000-0000-0000-000000000001"
    }
    resource_group = {
      name     = "rg-sec"
      location = "westeurope"
    }
    remote_objects = {
      diagnostics = {}
    }
    settings = {
      name                          = "core"
      sku_name                      = "Standard_B1"
      admin_object_ids              = ["00000000-0000-0000-0000-000000000002"]
      purge_protection_enabled      = true
      public_network_access_enabled = false
      network_acls = {
        bypass         = "AzureServices"
        default_action = "Deny"
      }
    }
  }

  assert {
    condition     = azurecaf_name.mhsm.resource_type == "azurerm_key_vault_managed_hardware_security_module" && azurerm_key_vault_managed_hardware_security_module.mhsm.purge_protection_enabled == true && azurerm_key_vault_managed_hardware_security_module.mhsm.network_acls[0].default_action == "Deny"
    error_message = "Expected Managed HSM with purge protection and Deny network ACL."
  }
}
