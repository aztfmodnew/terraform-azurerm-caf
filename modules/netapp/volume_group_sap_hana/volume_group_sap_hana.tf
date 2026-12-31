resource "azurecaf_name" "volume_group_sap_hana" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_netapp_volume_group_sap_hana"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_netapp_volume_group_sap_hana" "sap_hana" {
  name                   = azurecaf_name.volume_group_sap_hana.result
  location               = var.location
  resource_group_name    = var.resource_group_name
  account_name           = var.account_name
  application_identifier = var.settings.application_identifier
  group_description      = var.settings.group_description

  dynamic "volume" {
    for_each = try(var.settings.volumes, {})

    content {
      name                          = volume.value.name
      volume_path                   = volume.value.volume_path
      volume_spec_name              = volume.value.volume_spec_name
      service_level                 = volume.value.service_level
      storage_quota_in_gb           = volume.value.storage_quota_in_gb
      throughput_in_mibps           = volume.value.throughput_in_mibps
      protocols                     = volume.value.protocols
      security_style                = volume.value.security_style
      snapshot_directory_visible    = try(volume.value.snapshot_directory_visible, false)
      network_features              = try(volume.value.network_features, null)
      zone                          = try(volume.value.zone, null)
      encryption_key_source         = try(volume.value.encryption_key_source, null)
      key_vault_private_endpoint_id = try(volume.value.key_vault_private_endpoint_id, null)
      tags                          = merge(var.base_tags, try(volume.value.tags, {}))

      capacity_pool_id = coalesce(
        try(volume.value.capacity_pool_id, null),
        try(var.pools[volume.value.pool_key].pool.id, null)
      )

      subnet_id = coalesce(
        try(volume.value.subnet_id, null),
        try(var.vnets[try(volume.value.lz_key, var.client_config.landingzone_key)][volume.value.vnet_key].subnets[volume.value.subnet_key].id, null)
      )

      proximity_placement_group_id = try(
        coalesce(
          try(volume.value.proximity_placement_group_id, null),
          try(var.proximity_placement_groups[try(volume.value.proximity_placement_group.lz_key, var.client_config.landingzone_key)][try(volume.value.proximity_placement_group.key, volume.value.proximity_placement_group_key)].id, null)
        ),
        null
      )

      dynamic "export_policy_rule" {
        for_each = try(volume.value.export_policy_rules, try(volume.value.export_policy_rule, {}))

        content {
          rule_index          = export_policy_rule.value.rule_index
          allowed_clients     = export_policy_rule.value.allowed_clients
          nfsv3_enabled       = try(export_policy_rule.value.nfsv3_enabled, false)
          nfsv41_enabled      = try(export_policy_rule.value.nfsv41_enabled, true)
          unix_read_only      = try(export_policy_rule.value.unix_read_only, false)
          unix_read_write     = try(export_policy_rule.value.unix_read_write, true)
          root_access_enabled = try(export_policy_rule.value.root_access_enabled, true)
        }
      }

      dynamic "data_protection_replication" {
        for_each = try(volume.value.data_protection_replication, null) == null ? [] : [volume.value.data_protection_replication]

        content {
          endpoint_type             = try(data_protection_replication.value.endpoint_type, "dst")
          remote_volume_location    = data_protection_replication.value.remote_volume_location
          remote_volume_resource_id = data_protection_replication.value.remote_volume_resource_id
          replication_frequency     = data_protection_replication.value.replication_frequency
        }
      }

      dynamic "data_protection_snapshot_policy" {
        for_each = try(volume.value.data_protection_snapshot_policy, null) == null ? [] : [volume.value.data_protection_snapshot_policy]

        content {
          snapshot_policy_id = coalesce(
            try(data_protection_snapshot_policy.value.snapshot_policy_id, null),
            try(var.snapshot_policies[data_protection_snapshot_policy.value.snapshot_policy_key].id, null)
          )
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
