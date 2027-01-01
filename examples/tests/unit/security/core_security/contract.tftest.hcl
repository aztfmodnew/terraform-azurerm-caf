mock_provider "azurerm" {
  mock_data "azurerm_role_definition" {
    defaults = {
      id = "/providers/Microsoft.Authorization/roleDefinitions/acdd72a7-3385-48ef-bd42-f606fba81ae7"
    }
  }
}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "mock-caf-sec"
    }
  }
}

mock_provider "time" {}

run "managed_identity_isolation_scope" {
  command = plan

  module {
    source = "../modules/security/managed_identity"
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
    name                = "uami-regional"
    location            = "westeurope"
    resource_group_name = "rg-sec"
    base_tags           = {}
    settings = {
      isolation_scope = "Regional"
    }
  }

  assert {
    condition     = azurerm_user_assigned_identity.msi.isolation_scope == "Regional"
    error_message = "Expected isolation_scope to be wired on azurerm_user_assigned_identity."
  }
}

run "keyvault_write_only_secret" {
  command = plan

  module {
    source = "../modules/security/keyvault"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
      environment   = "dev"
    }
    client_config = {
      landingzone_key = "local"
      tenant_id       = "00000000-0000-0000-0000-000000000000"
      object_id       = "11111111-1111-1111-1111-111111111111"
    }
    base_tags      = false
    diagnostics    = { diagnostics_definition = {} }
    resource_group = { name = "rg-sec", location = "westeurope", tags = {} }
    settings = {
      name                       = "kv-sec"
      sku_name                   = "standard"
      rbac_authorization_enabled = true
      secrets = {
        ephemeral_api_key = {
          name             = "api-key"
          value_wo         = "super-secret-write-only"
          value_wo_version = 1
          content_type     = "text/plain"
        }
      }
    }
  }

  assert {
    condition     = azurerm_key_vault_secret.secret["ephemeral_api_key"].value == null
    error_message = "Expected value to be null when value_wo is used on azurerm_key_vault_secret."
  }

  assert {
    condition     = azurerm_key_vault_secret.secret["ephemeral_api_key"].value_wo_version == 1
    error_message = "Expected value_wo_version to be wired on azurerm_key_vault_secret."
  }
}

run "keyvault_key_release_policy" {
  command = plan

  module {
    source = "../modules/security/keyvault_key"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config = { landingzone_key = "local" }
    keyvaults = {
      local = {
        kv1 = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sec/providers/Microsoft.KeyVault/vaults/kv-sec"
        }
      }
    }
    settings = {
      name         = "cmk-confidential"
      keyvault_key = "kv1"
      key_type     = "RSA-HSM"
      key_size     = 2048
      key_opts     = ["decrypt", "encrypt", "sign", "unwrapKey", "verify", "wrapKey"]
      release_policy = {
        immutable = true
        json      = "{\"version\":\"1.0.0\",\"anyOf\":[{\"authority\":\"https://sharedweu.weu.attest.azure.net\",\"allOf\":[{\"claim\":\"x-ms-attestation-type\",\"equals\":\"sevsnpvm\"}]}]}"
      }
    }
  }

  assert {
    condition     = azurerm_key_vault_key.key.release_policy[0].immutable == true
    error_message = "Expected release_policy block to be wired on azurerm_key_vault_key."
  }
}

run "disk_encryption_set_federated_client_id" {
  command = plan

  module {
    source = "../modules/security/disk_encryption_set_external"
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
    location            = "westeurope"
    resource_group_name = "rg-sec"
    base_tags           = {}
    managed_identities  = {}
    key_vault_key_id    = "https://kv-sec.vault.azure.net/keys/cmk-disk/00000000000000000000000000000001"
    settings = {
      name                = "des-cross-tenant"
      federated_client_id = "22222222-2222-2222-2222-222222222222"
    }
  }

  assert {
    condition     = azurerm_disk_encryption_set.encryption_set.federated_client_id == "22222222-2222-2222-2222-222222222222"
    error_message = "Expected federated_client_id to be wired on azurerm_disk_encryption_set."
  }
}

run "lighthouse_definition_eligible_authorization_and_plan" {
  command = plan

  module {
    source = "../modules/security/lighthouse_definition"
  }

  variables {
    client_config = { landingzone_key = "local" }
    resources     = {}
    settings = {
      name               = "lh-msp-jit"
      description        = "MSP managed access with PIM JIT"
      managing_tenant_id = "33333333-3333-3333-3333-333333333333"
      managed_subscription_id = {
        id = "/subscriptions/00000000-0000-0000-0000-000000000000"
      }
      authorizations = {
        reader = {
          built_in_role_name     = "Reader"
          principal_display_name = "MSP Readers"
          azuread_group = {
            id = "55555555-5555-5555-5555-555555555555"
          }
        }
      }
      eligible_authorizations = {
        jit_contributor = {
          role_definition_id     = "b24988ac-6180-42a0-ab88-20f7382dd24c"
          principal_id           = "44444444-4444-4444-4444-444444444444"
          principal_display_name = "MSP Engineers"
          just_in_time_access_policy = {
            maximum_activation_duration = "PT8H"
            multi_factor_auth_provider  = "Azure"
          }
        }
      }
      plan = {
        name      = "msp-plan"
        publisher = "contoso"
        product   = "managed-lz"
        version   = "1.0.0"
      }
    }
  }

  assert {
    condition     = length(azurerm_lighthouse_definition.definition.eligible_authorization) == 1
    error_message = "Expected eligible_authorization block to be wired on azurerm_lighthouse_definition."
  }

  assert {
    condition     = azurerm_lighthouse_definition.definition.plan[0].name == "msp-plan"
    error_message = "Expected plan block to be wired on azurerm_lighthouse_definition."
  }
}
