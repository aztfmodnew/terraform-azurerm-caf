mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "mockcafdb4"
    }
  }
}

mock_provider "random" {}

run "postgresql_flexible_server_modern_features" {
  command = plan

  module {
    source = "../modules/databases/postgresql_flexible_server"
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
    client_config = {
      landingzone_key = "local"
      tenant_id       = "00000000-0000-0000-0000-000000000000"
    }
    base_tags         = false
    vnets             = {}
    private_endpoints = {}
    resource_group    = { name = "rg-db", location = "westeurope", tags = {} }
    remote_objects = {
      diagnostics = { diagnostics_definition = {} }
      managed_identities = {
        local = {
          pg_uami = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-db/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-pg-local"
          }
        }
        platform = {
          shared_uami = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-shared/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-pg-remote"
          }
        }
      }
    }
    settings = {
      name                              = "psql-w4"
      postgresql_databases              = {}
      version                           = "16"
      sku_name                          = "GP_Standard_D4s_v3"
      storage_mb                        = 65536
      storage_tier                      = "P10"
      auto_grow_enabled                 = true
      geo_redundant_backup_enabled      = true
      administrator_username            = "pgadmin"
      administrator_password_wo         = "SuperSecretWriteOnly#2027!"
      administrator_password_wo_version = 1
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["pg_uami"]
        remote = {
          platform = {
            managed_identity_keys = ["shared_uami"]
          }
        }
      }
      customer_managed_key = {
        key_vault_key_id                  = "https://kv-db.vault.azure.net/keys/cmk-pg/00000000000000000000000000000001"
        primary_user_assigned_identity_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-db/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-pg-local"
      }
    }
  }

  assert {
    condition     = azurerm_postgresql_flexible_server.postgresql.administrator_password == null && azurerm_postgresql_flexible_server.postgresql.administrator_password_wo_version == 1
    error_message = "Expected write-only password to suppress administrator_password and wire administrator_password_wo_version."
  }

  assert {
    condition     = azurerm_postgresql_flexible_server.postgresql.auto_grow_enabled == true && azurerm_postgresql_flexible_server.postgresql.geo_redundant_backup_enabled == true
    error_message = "Expected auto_grow_enabled and geo_redundant_backup_enabled on azurerm_postgresql_flexible_server."
  }

  assert {
    condition     = azurerm_postgresql_flexible_server.postgresql.identity[0].type == "UserAssigned" && length(azurerm_postgresql_flexible_server.postgresql.identity[0].identity_ids) == 2
    error_message = "Expected local and remote managed identities to resolve on azurerm_postgresql_flexible_server."
  }

  assert {
    condition     = length(azurerm_postgresql_flexible_server.postgresql.customer_managed_key) == 1
    error_message = "Expected customer_managed_key block on azurerm_postgresql_flexible_server."
  }
}

run "mssql_server_modern_features" {
  command = plan

  module {
    source = "../modules/databases/mssql_server"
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
    base_tags           = false
    location            = "westeurope"
    resource_group_name = "rg-sql"
    resource_group      = { name = "rg-sql", location = "westeurope", tags = {} }
    storage_accounts    = {}
    azuread_groups      = {}
    vnets               = {}
    private_endpoints   = {}
    resource_groups     = {}
    keyvault_id         = null
    remote_objects      = {}
    settings = {
      name                                     = "sql-w4"
      administrator_login                      = "sqladmin"
      administrator_login_password_wo          = "SuperSecretSqlWriteOnly#2027!"
      administrator_login_password_wo_version  = 1
      express_vulnerability_assessment_enabled = true
      outbound_network_restriction_enabled     = true
      transparent_data_encryption = {
        enable                = true
        key_vault_key_id      = "https://kv-sql.vault.azure.net/keys/cmk-sql/00000000000000000000000000000001"
        auto_rotation_enabled = true
      }
    }
  }

  assert {
    condition     = azurerm_mssql_server.mssql.administrator_login_password == null && azurerm_mssql_server.mssql.administrator_login_password_wo_version == 1
    error_message = "Expected write-only password to suppress administrator_login_password and wire administrator_login_password_wo_version."
  }

  assert {
    condition     = azurerm_mssql_server.mssql.express_vulnerability_assessment_enabled == true && azurerm_mssql_server.mssql.outbound_network_restriction_enabled == true
    error_message = "Expected express_vulnerability_assessment_enabled and outbound_network_restriction_enabled on azurerm_mssql_server."
  }

  assert {
    condition     = azurerm_mssql_server_transparent_data_encryption.tde[0].auto_rotation_enabled == true
    error_message = "Expected auto_rotation_enabled on azurerm_mssql_server_transparent_data_encryption."
  }
}

run "cosmosdb_account_modern_features" {
  command = plan

  module {
    source = "../modules/databases/cosmos_dbs"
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
    client_config     = { landingzone_key = "local" }
    base_tags         = false
    diagnostics       = { diagnostics_definition = {} }
    private_endpoints = {}
    resource_groups   = {}
    vnets             = {}
    resource_group    = { name = "rg-cosmos", location = "westeurope", tags = {} }
    settings = {
      name                                  = "cosmos-w4"
      offer_type                            = "Standard"
      kind                                  = "GlobalDocumentDB"
      burst_capacity_enabled                = true
      minimal_tls_version                   = "Tls12"
      network_acl_bypass_for_azure_services = true
      partition_merge_enabled               = true
      analytical_storage_enabled            = true
      analytical_storage = {
        schema_type = "WellDefined"
      }
      backup = {
        type = "Continuous"
        tier = "Continuous30Days"
      }
      capacity = {
        total_throughput_limit = 4000
      }
      cors_rule = {
        allowed_headers    = ["*"]
        allowed_methods    = ["GET", "POST"]
        allowed_origins    = ["https://app.contoso.com"]
        exposed_headers    = ["x-ms-request-charge"]
        max_age_in_seconds = 3600
      }
      consistency_policy = {
        consistency_level = "Session"
      }
      geo_locations = {
        primary = {
          region            = "region1"
          failover_priority = 0
        }
      }
    }
  }

  assert {
    condition     = azurerm_cosmosdb_account.cosmos_account.burst_capacity_enabled == true && azurerm_cosmosdb_account.cosmos_account.minimal_tls_version == "Tls12"
    error_message = "Expected burst_capacity_enabled and minimal_tls_version on azurerm_cosmosdb_account."
  }

  assert {
    condition     = azurerm_cosmosdb_account.cosmos_account.backup[0].type == "Continuous" && azurerm_cosmosdb_account.cosmos_account.capacity[0].total_throughput_limit == 4000
    error_message = "Expected backup and capacity blocks on azurerm_cosmosdb_account."
  }

  assert {
    condition     = azurerm_cosmosdb_account.cosmos_account.analytical_storage[0].schema_type == "WellDefined" && length(azurerm_cosmosdb_account.cosmos_account.cors_rule) == 1
    error_message = "Expected analytical_storage and cors_rule blocks on azurerm_cosmosdb_account."
  }
}
