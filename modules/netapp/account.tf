locals {
  netapp_direct_identities = try(var.settings.identity.identity_ids, [])

  netapp_local_identities = flatten([
    for managed_identity_key in try(var.settings.identity.managed_identity_keys, []) : [
      var.managed_identities[var.client_config.landingzone_key][managed_identity_key].id
    ]
  ])

  netapp_remote_identities = flatten([
    for lz_key, value in try(var.settings.identity.remote, {}) : [
      for managed_identity_key in try(value.managed_identity_keys, []) : [
        var.managed_identities[lz_key][managed_identity_key].id
      ]
    ]
  ])

  netapp_identity_ids = distinct(concat(
    local.netapp_direct_identities,
    local.netapp_local_identities,
    local.netapp_remote_identities
  ))
}

resource "azurecaf_name" "account" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_netapp_account"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_netapp_account" "account" {
  # Must be unique for the subscription.
  name                = azurecaf_name.account.result
  resource_group_name = var.resource_group_name
  location            = var.location
  tags                = local.tags

  dynamic "identity" {
    for_each = try(var.settings.identity, null) == null ? [] : [var.settings.identity]

    content {
      type         = identity.value.type
      identity_ids = lower(identity.value.type) == "userassigned" ? local.netapp_identity_ids : null
    }
  }

  dynamic "active_directory" {
    for_each = try(var.settings.active_directory, null) == null ? [] : [var.settings.active_directory]

    content {
      dns_servers                                     = active_directory.value.dns_servers
      domain                                          = active_directory.value.domain
      smb_server_name                                 = active_directory.value.smb_server_name
      username                                        = active_directory.value.username
      password                                        = active_directory.value.password
      organizational_unit                             = try(active_directory.value.organizational_unit, null)
      administrator_users                             = try(active_directory.value.administrator_users, null)
      aes_encryption_enabled                          = try(active_directory.value.aes_encryption_enabled, null)
      backup_users                                    = try(active_directory.value.backup_users, null)
      domain_controller_connection_encryption_enabled = try(active_directory.value.domain_controller_connection_encryption_enabled, null)
      kerberos_ad_name                                = try(active_directory.value.kerberos_ad_name, null)
      kerberos_kdc_ip                                 = try(active_directory.value.kerberos_kdc_ip, null)
      ldap_over_tls_enabled                           = try(active_directory.value.ldap_over_tls_enabled, null)
      ldap_signing_enabled                            = try(active_directory.value.ldap_signing_enabled, null)
      local_nfs_users_with_ldap_allowed               = try(active_directory.value.local_nfs_users_with_ldap_allowed, null)
      security_users                                  = try(active_directory.value.security_users, active_directory.value.security_operators, null)
      server_root_ca_certificate                      = try(active_directory.value.server_root_ca_certificate, null)
      site_name                                       = try(active_directory.value.site_name, null)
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
