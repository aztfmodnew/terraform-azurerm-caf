mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "mockcafw3"
    }
  }
}

run "storage_account_public_network_access_legacy_null_and_bool" {
  command = plan

  module {
    source = "../modules/storage_account"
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
    client_config   = { landingzone_key = "local" }
    base_tags       = false
    var_folder_path = ""
    diagnostics     = { diagnostics_definition = {} }
    resource_group  = { name = "rg-stg", location = "westeurope", tags = {} }
    storage_account = {
      name                          = "stwave3"
      account_tier                  = "Standard"
      account_replication_type      = "ZRS"
      public_network_access         = null
      public_network_access_enabled = false
      allowed_copy_scope            = "AAD"
      smb_oauth_enabled             = true
    }
  }

  assert {
    condition     = azurerm_storage_account.stg.public_network_access == "Disabled"
    error_message = "Expected public_network_access = null with legacy public_network_access_enabled = false to resolve to 'Disabled'."
  }

  assert {
    condition     = azurerm_storage_account.stg.allowed_copy_scope == "AAD"
    error_message = "Expected allowed_copy_scope to be wired on azurerm_storage_account."
  }

  assert {
    condition     = azurerm_storage_account.stg.smb_oauth_enabled == true
    error_message = "Expected smb_oauth_enabled to be wired on azurerm_storage_account."
  }
}

run "storage_account_public_network_access_legacy_string_false" {
  command = plan

  module {
    source = "../modules/storage_account"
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
    client_config   = { landingzone_key = "local" }
    base_tags       = false
    var_folder_path = ""
    diagnostics     = { diagnostics_definition = {} }
    resource_group  = { name = "rg-stg", location = "westeurope", tags = {} }
    storage_account = {
      name                          = "stwave3str"
      public_network_access_enabled = "false"
    }
  }

  assert {
    condition     = azurerm_storage_account.stg.public_network_access == "Disabled"
    error_message = "Expected legacy string public_network_access_enabled = 'false' to resolve to 'Disabled'."
  }
}

run "storage_account_public_network_access_direct" {
  command = plan

  module {
    source = "../modules/storage_account"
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
    client_config   = { landingzone_key = "local" }
    base_tags       = false
    var_folder_path = ""
    diagnostics     = { diagnostics_definition = {} }
    resource_group  = { name = "rg-stg", location = "westeurope", tags = {} }
    storage_account = {
      name                  = "stwave3direct"
      public_network_access = "SecuredByPerimeter"
    }
  }

  assert {
    condition     = azurerm_storage_account.stg.public_network_access == "SecuredByPerimeter"
    error_message = "Expected direct public_network_access value to be preserved."
  }
}

run "container_registry_enterprise_features" {
  command = plan

  module {
    source = "../modules/compute/container_registry"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
      regions       = { region1 = "westeurope" }
    }
    client_config                 = { landingzone_key = "local" }
    base_tags                     = false
    diagnostics                   = { diagnostics_definition = {} }
    resource_group                = { name = "rg-acr", location = "westeurope", tags = {} }
    name                          = "acrw3"
    sku                           = "Premium"
    public_network_access_enabled = false
    managed_identities = {
      local = {
        acr_uami = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-acr/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-acr-local"
        }
      }
      platform = {
        shared_uami = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-shared/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-acr-remote"
        }
      }
    }
    settings = {
      zone_redundancy_enabled                      = true
      export_policy_enabled                        = false
      quarantine_policy_enabled                    = true
      data_endpoint_enabled                        = true
      network_rule_bypass_option                   = "AzureServices"
      network_rule_bypass_for_tasks_enabled        = true
      azuread_authentication_as_arm_policy_enabled = true
      role_assignment_mode                         = "AbacRepositoryPermissions"
      retention_policy_in_days                     = 30
      encryption = {
        key_vault_key_id   = "https://kv-acr.vault.azure.net/keys/cmk-acr/00000000000000000000000000000001"
        identity_client_id = "11111111-1111-1111-1111-111111111111"
      }
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["acr_uami"]
        remote = {
          platform = {
            managed_identity_keys = ["shared_uami"]
          }
        }
      }
    }
  }

  assert {
    condition     = azurerm_container_registry.acr.zone_redundancy_enabled == true
    error_message = "Expected zone_redundancy_enabled on azurerm_container_registry."
  }

  assert {
    condition     = azurerm_container_registry.acr.role_assignment_mode == "AbacRepositoryPermissions"
    error_message = "Expected role_assignment_mode on azurerm_container_registry."
  }

  assert {
    condition     = length(azurerm_container_registry.acr.encryption) == 1 && azurerm_container_registry.acr.encryption[0].identity_client_id == "11111111-1111-1111-1111-111111111111"
    error_message = "Expected singleton settings.encryption object to expand cleanly on azurerm_container_registry."
  }

  assert {
    condition     = azurerm_container_registry.acr.identity[0].type == "UserAssigned" && length(azurerm_container_registry.acr.identity[0].identity_ids) == 2
    error_message = "Expected local and remote managed identities to resolve on azurerm_container_registry."
  }
}

run "container_app_environment_modern_features" {
  command = plan

  module {
    source = "../modules/compute/container_app_environment"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    base_tags            = false
    client_config        = { landingzone_key = "local" }
    location             = "westeurope"
    resource_group_name  = "rg-cae"
    resource_group       = { name = "rg-cae", location = "westeurope", tags = {} }
    diagnostics          = {}
    diagnostic_profiles  = {}
    combined_diagnostics = { diagnostics_definition = {} }
    subnet_id            = null
    managed_identities = {
      local = {
        cae_uami = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-cae/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-cae-local"
        }
      }
      platform = {
        shared_uami = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-shared/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-cae-remote"
        }
      }
    }
    settings = {
      name                               = "cae-w3"
      logs_destination                   = "log-analytics"
      log_analytics_workspace_id         = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-cae/providers/Microsoft.OperationalInsights/workspaces/law-cae"
      infrastructure_resource_group_name = "rg-cae-infra"
      mutual_tls_enabled                 = true
      public_network_access              = "Disabled"
      workload_profiles = [
        {
          name                  = "Consumption"
          workload_profile_type = "Consumption"
        }
      ]
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["cae_uami"]
        remote = {
          platform = {
            managed_identity_keys = ["shared_uami"]
          }
        }
      }
    }
  }

  assert {
    condition     = azurerm_container_app_environment.cae.mutual_tls_enabled == true
    error_message = "Expected mutual_tls_enabled on azurerm_container_app_environment."
  }

  assert {
    condition     = azurerm_container_app_environment.cae.public_network_access == "Disabled"
    error_message = "Expected public_network_access on azurerm_container_app_environment."
  }

  assert {
    condition     = azurerm_container_app_environment.cae.identity[0].type == "UserAssigned" && length(azurerm_container_app_environment.cae.identity[0].identity_ids) == 2
    error_message = "Expected local and remote managed identities to resolve on azurerm_container_app_environment."
  }
}

run "aks_ai_toolchain_bootstrap_and_gpu_driver" {
  command = plan

  module {
    source = "../modules/compute/aks"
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
    client_config  = { landingzone_key = "local", tenant_id = "00000000-0000-0000-0000-000000000000" }
    base_tags      = false
    resource_group = { name = "rg-aks", location = "westeurope", tags = {} }
    settings = {
      name                     = "aks-w3"
      node_resource_group_name = "rg-aks-nodes"
      dns_prefix               = "aksw3"
      identity = {
        type = "SystemAssigned"
      }
      ai_toolchain_operator_enabled = true
      bootstrap_profile = {
        artifact_source = "Direct"
      }
      upgrade_override = {
        force_upgrade_enabled = false
      }
      default_node_pool = {
        name           = "system"
        vm_size        = "Standard_D4s_v5"
        vnet_subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-aks"
      }
      node_pools = {
        gpu = {
          name           = "gpu"
          vm_size        = "Standard_NC4as_T4_v3"
          gpu_driver     = "Install"
          vnet_subnet_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-net/providers/Microsoft.Network/virtualNetworks/vnet-aks/subnets/snet-aks"
        }
      }
    }
  }

  assert {
    condition     = azurerm_kubernetes_cluster.aks.ai_toolchain_operator_enabled == true
    error_message = "Expected ai_toolchain_operator_enabled on azurerm_kubernetes_cluster."
  }

  assert {
    condition     = azurerm_kubernetes_cluster.aks.bootstrap_profile[0].artifact_source == "Direct"
    error_message = "Expected bootstrap_profile block on azurerm_kubernetes_cluster."
  }

  assert {
    condition     = azurerm_kubernetes_cluster_node_pool.nodepools["gpu"].gpu_driver == "Install"
    error_message = "Expected gpu_driver on azurerm_kubernetes_cluster_node_pool."
  }
}
