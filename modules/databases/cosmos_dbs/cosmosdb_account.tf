## Naming Convention
resource "azurecaf_name" "cdb" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_cosmosdb_account"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
}

## Cosmos DB account
resource "azurerm_cosmosdb_account" "cosmos_account" {
  name                = azurecaf_name.cdb.result
  location            = local.location
  resource_group_name = local.resource_group_name
  offer_type          = var.settings.offer_type
  kind                = try(var.settings.kind, "GlobalDocumentDB")
  tags                = local.tags

  free_tier_enabled                     = try(var.settings.free_tier_enabled, false)
  ip_range_filter                       = try(var.settings.ip_range_filter, null)
  multiple_write_locations_enabled      = try(var.settings.multiple_write_locations_enabled, false)
  automatic_failover_enabled            = try(var.settings.automatic_failover_enabled, null)
  is_virtual_network_filter_enabled     = try(var.settings.is_virtual_network_filter_enabled, null)
  create_mode                           = try(var.settings.create_mode, null)
  public_network_access_enabled         = try(var.settings.public_network_access_enabled, true)
  access_key_metadata_writes_enabled    = try(var.settings.access_key_metadata_writes_enabled, null)
  local_authentication_enabled          = try(var.settings.local_authentication_enabled, var.settings.local_authentication_disabled == null ? null : !var.settings.local_authentication_disabled, null)
  analytical_storage_enabled            = try(var.settings.analytical_storage_enabled, null)
  burst_capacity_enabled                = try(var.settings.burst_capacity_enabled, null)
  default_identity_type                 = try(var.settings.default_identity_type, null)
  key_vault_key_id                      = try(var.settings.key_vault_key_id, null)
  minimal_tls_version                   = try(var.settings.minimal_tls_version, null)
  mongo_server_version                  = try(var.settings.mongo_server_version, null)
  network_acl_bypass_for_azure_services = try(var.settings.network_acl_bypass_for_azure_services, null)
  network_acl_bypass_ids                = try(var.settings.network_acl_bypass_ids, null)
  partition_merge_enabled               = try(var.settings.partition_merge_enabled, null)

  dynamic "identity" {
    for_each = can(var.settings.identity) ? [var.settings.identity] : []
    content {
      type         = identity.value.type
      identity_ids = local.managed_identities
    }
  }

  dynamic "analytical_storage" {
    for_each = try(var.settings.analytical_storage, null) == null ? [] : [var.settings.analytical_storage]

    content {
      schema_type = analytical_storage.value.schema_type
    }
  }

  dynamic "backup" {
    for_each = try(var.settings.backup, null) == null ? [] : [var.settings.backup]

    content {
      type                = backup.value.type
      tier                = try(backup.value.tier, null)
      interval_in_minutes = try(backup.value.interval_in_minutes, null)
      retention_in_hours  = try(backup.value.retention_in_hours, null)
      storage_redundancy  = try(backup.value.storage_redundancy, null)
    }
  }

  dynamic "capacity" {
    for_each = try(var.settings.capacity, null) == null ? [] : [var.settings.capacity]

    content {
      total_throughput_limit = capacity.value.total_throughput_limit
    }
  }

  dynamic "cors_rule" {
    for_each = try(var.settings.cors_rule, null) == null ? [] : [var.settings.cors_rule]

    content {
      allowed_headers    = cors_rule.value.allowed_headers
      allowed_methods    = cors_rule.value.allowed_methods
      allowed_origins    = cors_rule.value.allowed_origins
      exposed_headers    = cors_rule.value.exposed_headers
      max_age_in_seconds = try(cors_rule.value.max_age_in_seconds, null)
    }
  }

  dynamic "consistency_policy" {
    for_each = lookup(var.settings, "consistency_policy", {}) == {} ? [] : [1]

    content {
      consistency_level       = var.settings.consistency_policy.consistency_level
      max_interval_in_seconds = try(var.settings.consistency_policy.max_interval_in_seconds, null)
      max_staleness_prefix    = try(var.settings.consistency_policy.max_staleness_prefix, null)
    }
  }

  # Primary location (Write Region)
  dynamic "geo_location" {
    for_each = var.settings.geo_locations

    content {
      location          = try(var.global_settings.regions[geo_location.value.region], geo_location.value.location)
      failover_priority = geo_location.value.failover_priority
      zone_redundant    = try(geo_location.value.zone_redundant, null)
    }
  }

  # Optional
  dynamic "capabilities" {
    for_each = try(toset(var.settings.capabilities), [])

    content {
      name = capabilities.value
    }
  }
  dynamic "virtual_network_rule" {
    for_each = try(var.settings.network_rules, {})
    content {
      id                                   = can(virtual_network_rule.value.id) ? virtual_network_rule.value.id : var.vnets[try(virtual_network_rule.value.lz_key, var.client_config.landingzone_key)][virtual_network_rule.value.vnet_key].subnets[virtual_network_rule.value.subnet_key].id
      ignore_missing_vnet_service_endpoint = try(virtual_network_rule.value.ignore_missing_vnet_service_endpoint, null)
    }
  }

  dynamic "restore" {
    for_each = try(var.settings.restore, null) != null ? [var.settings.restore] : []
    content {
      source_cosmosdb_account_id = try(restore.value.source_cosmosdb_account_id, null)
      restore_timestamp_in_utc   = try(restore.value.restore_timestamp_in_utc, null)
      dynamic "database" {
        for_each = try(var.settings.database, null) != null ? [var.settings.database] : []
        content {
          name             = try(database.value.name, null)
          collection_names = try(database.value.collection_names, null)
        }
      }
    }
  }

  dynamic "timeouts" {
    for_each = try(var.settings.timeouts, null) == null ? [] : [var.settings.timeouts]

    content {
      create = try(timeouts.value.create, null)
      read   = try(timeouts.value.read, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}

