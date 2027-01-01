resource "azurerm_mssql_server" "mssql" {
  name                                     = azurecaf_name.mssql.result
  resource_group_name                      = local.resource_group_name
  location                                 = local.location
  version                                  = try(var.settings.version, "12.0")
  administrator_login                      = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true ? null : var.settings.administrator_login
  administrator_login_password             = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true || try(var.settings.administrator_login_password_wo, null) != null ? null : (try(var.settings.administrator_login_password, null) != null ? var.settings.administrator_login_password : azurerm_key_vault_secret.sql_admin_password[0].value)
  administrator_login_password_wo          = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true ? null : try(var.settings.administrator_login_password_wo, null)
  administrator_login_password_wo_version  = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true ? null : try(var.settings.administrator_login_password_wo_version, null)
  public_network_access_enabled            = try(var.settings.public_network_access_enabled, false)
  outbound_network_restriction_enabled     = try(var.settings.outbound_network_restriction_enabled, null)
  express_vulnerability_assessment_enabled = try(var.settings.express_vulnerability_assessment_enabled, null)
  connection_policy                        = try(var.settings.connection_policy, null)
  minimum_tls_version                      = try(var.settings.minimum_tls_version, "1.2")
  tags                                     = local.tags

  transparent_data_encryption_key_vault_key_id = try(var.settings.transparent_data_encryption_key_vault_key_id, null)

  dynamic "azuread_administrator" {
    for_each = can(var.settings.azuread_administrator) ? [var.settings.azuread_administrator] : []

    content {
      azuread_authentication_only = try(var.settings.azuread_administrator.azuread_authentication_only, false)
      login_username              = can(var.settings.azuread_administrator.login_username) ? var.settings.azuread_administrator.login_username : try(var.azuread_groups[var.client_config.landingzone_key][var.settings.azuread_administrator.azuread_group_key].display_name, var.azuread_groups[var.settings.azuread_administrator.lz_key][var.settings.azuread_administrator.azuread_group_key].display_name)
      object_id                   = can(var.settings.azuread_administrator.object_id) ? var.settings.azuread_administrator.object_id : try(var.azuread_groups[var.client_config.landingzone_key][var.settings.azuread_administrator.azuread_group_key].object_id, var.azuread_groups[var.settings.azuread_administrator.lz_key][var.settings.azuread_administrator.azuread_group_key].object_id)
      tenant_id                   = can(var.settings.azuread_administrator.tenant_id) ? var.settings.azuread_administrator.tenant_id : try(var.azuread_groups[var.client_config.landingzone_key][var.settings.azuread_administrator.azuread_group_key].tenant_id, var.azuread_groups[var.settings.azuread_administrator.lz_key][var.settings.azuread_administrator.azuread_group_key].tenant_id)
    }
  }

  dynamic "identity" {
    for_each = can(var.settings.identity) ? [var.settings.identity] : []

    content {
      type         = identity.value.type
      identity_ids = try(local.managed_identities, null)
    }
  }

  primary_user_assigned_identity_id = try(var.settings.identity.primary_user_assigned_identity_id, var.managed_identities[var.client_config.landingzone_key][var.settings.identity.primary_user_assigned_identity_key].id, null)

}

resource "azurerm_mssql_firewall_rule" "firewall_rules" {
  for_each = try(var.settings.firewall_rules, {})

  name             = each.value.name
  server_id        = azurerm_mssql_server.mssql.id
  start_ip_address = each.value.start_ip_address
  end_ip_address   = each.value.end_ip_address
}

resource "azurerm_mssql_virtual_network_rule" "network_rules" {
  for_each = try(var.settings.network_rules, {})

  name                                 = each.value.name
  server_id                            = azurerm_mssql_server.mssql.id
  subnet_id                            = can(each.value.subnet_id) ? each.value.subnet_id : var.vnets[try(each.value.lz_key, var.client_config.landingzone_key)][each.value.vnet_key].subnets[each.value.subnet_key].id
  ignore_missing_vnet_service_endpoint = try(each.value.ignore_missing_vnet_service_endpoint, null)
}

resource "azurecaf_name" "mssql" {
  name          = var.settings.name
  resource_type = "azurerm_sql_server"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

# Generate sql server random admin password if not provided in the attribute administrator_login_password
resource "random_password" "sql_admin" {
  count = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true ? 0 : (try(var.settings.administrator_login_password, null) == null && try(var.settings.administrator_login_password_wo, null) == null ? 1 : 0)

  length           = 128
  special          = true
  upper            = true
  numeric          = true
  override_special = "$#%"
}

# Store the generated password into keyvault
resource "azurerm_key_vault_secret" "sql_admin_password" {
  count = try(var.settings.azuread_administrator.azuread_authentication_only, false) == true ? 0 : (try(var.settings.administrator_login_password, null) == null && try(var.settings.administrator_login_password_wo, null) == null ? 1 : 0)

  name            = can(var.settings.keyvault_secret_name) ? var.settings.keyvault_secret_name : format("%s-password", azurecaf_name.mssql.result)
  value           = random_password.sql_admin[0].result
  key_vault_id    = var.keyvault_id
  content_type    = "text/plain"
  not_before_date = try(var.settings.administrator_login_password_not_before, null)
  expiration_date = try(var.settings.administrator_login_password_expiration_date, timeadd(timestamp(), "2160h")) # 2160 hours = 90 days

  lifecycle {
    ignore_changes = [
      value
    ]
  }
}


resource "azurerm_mssql_server_transparent_data_encryption" "tde" {
  count = try(var.settings.transparent_data_encryption.enable, false) ? 1 : 0

  server_id             = azurerm_mssql_server.mssql.id
  key_vault_key_id      = try(coalesce(try(var.settings.transparent_data_encryption.key_vault_key_id, null), try(var.remote_objects.keyvault_keys[try(var.settings.transparent_data_encryption.encryption_key.lz_key, var.client_config.landingzone_key)][var.settings.transparent_data_encryption.encryption_key.keyvault_key_key].id, null)), null)
  auto_rotation_enabled = try(var.settings.transparent_data_encryption.auto_rotation_enabled, null)
}