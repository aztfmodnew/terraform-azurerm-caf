resource "azurecaf_name" "volume" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_netapp_volume"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_netapp_volume" "volume" {
  # A volume name must be unique within each capacity pool. It must be at least three characters long. You can use any alphanumeric characters.
  name                                = azurecaf_name.volume.result
  resource_group_name                 = var.resource_group_name
  location                            = var.location
  account_name                        = var.account_name
  volume_path                         = var.settings.volume_path
  pool_name                           = var.pool_name
  service_level                       = var.service_level
  protocols                           = try(var.settings.protocols, [])
  subnet_id                           = var.subnet_id
  storage_quota_in_gb                 = try(var.settings.storage_quota_in_gb, 100)
  zone                                = try(var.settings.zone, null)
  network_features                    = try(var.settings.network_features, null)
  security_style                      = try(var.settings.security_style, null)
  throughput_in_mibps                 = try(var.settings.throughput_in_mibps, null)
  snapshot_directory_visible          = try(var.settings.snapshot_directory_visible, null)
  large_volume_enabled                = try(var.settings.large_volume_enabled, null)
  encryption_key_source               = try(var.settings.encryption_key_source, null)
  key_vault_private_endpoint_id       = try(var.settings.key_vault_private_endpoint_id, null)
  kerberos_enabled                    = try(var.settings.kerberos_enabled, null)
  smb_continuous_availability_enabled = try(var.settings.smb_continuous_availability_enabled, null)
  smb3_protocol_encryption_enabled    = try(var.settings.smb3_protocol_encryption_enabled, null)
  unix_permissions                    = try(var.settings.unix_permissions, null)
  create_from_snapshot_resource_id    = try(var.settings.create_from_snapshot_resource_id, null)
  tags                                = var.tags

  dynamic "export_policy_rule" {
    for_each = var.export_policy_rule

    content {
      rule_index          = export_policy_rule.value["rule_index"]
      allowed_clients     = export_policy_rule.value["allowed_clients"]
      protocol            = try(export_policy_rule.value.protocol, export_policy_rule.value.protocols_enabled, null)
      unix_read_only      = try(export_policy_rule.value["unix_read_only"], null)
      unix_read_write     = try(export_policy_rule.value["unix_read_write"], null)
      root_access_enabled = try(export_policy_rule.value["root_access_enabled"], false)
    }
  }

  dynamic "data_protection_replication" {
    for_each = try(var.settings.data_protection_replication, null) == null ? [] : [var.settings.data_protection_replication]

    content {
      endpoint_type             = try(data_protection_replication.value.endpoint_type, "dst")
      remote_volume_location    = data_protection_replication.value.remote_volume_location
      remote_volume_resource_id = data_protection_replication.value.remote_volume_resource_id
      replication_frequency     = data_protection_replication.value.replication_frequency
    }
  }

  dynamic "data_protection_snapshot_policy" {
    for_each = try(var.settings.data_protection_snapshot_policy, null) == null ? [] : [var.settings.data_protection_snapshot_policy]

    content {
      snapshot_policy_id = data_protection_snapshot_policy.value.snapshot_policy_id
    }
  }

  dynamic "data_protection_backup_policy" {
    for_each = try(var.settings.data_protection_backup_policy, null) == null ? [] : [var.settings.data_protection_backup_policy]

    content {
      backup_policy_id = data_protection_backup_policy.value.backup_policy_id
      backup_vault_id  = data_protection_backup_policy.value.backup_vault_id
      policy_enabled   = try(data_protection_backup_policy.value.policy_enabled, true)
    }
  }

  dynamic "data_protection_advanced_ransomware" {
    for_each = try(var.settings.data_protection_advanced_ransomware, null) == null ? [] : [var.settings.data_protection_advanced_ransomware]

    content {
      protection_enabled = data_protection_advanced_ransomware.value.protection_enabled
    }
  }

  dynamic "cool_access" {
    for_each = try(var.settings.cool_access, null) == null ? [] : [var.settings.cool_access]

    content {
      coolness_period_in_days = cool_access.value.coolness_period_in_days
      retrieval_policy        = cool_access.value.retrieval_policy
      tiering_policy          = cool_access.value.tiering_policy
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

  lifecycle {
    ignore_changes = [resource_group_name, location, name]
  }
}
