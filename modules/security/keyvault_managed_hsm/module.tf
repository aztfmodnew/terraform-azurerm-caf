resource "azurerm_key_vault_managed_hardware_security_module" "mhsm" {
  name                                      = azurecaf_name.mhsm.result
  resource_group_name                       = local.resource_group_name
  location                                  = local.location
  sku_name                                  = var.settings.sku_name
  tenant_id                                 = local.tenant_id
  admin_object_ids                          = var.settings.admin_object_ids
  purge_protection_enabled                  = var.settings.purge_protection_enabled
  soft_delete_retention_days                = var.settings.soft_delete_retention_days
  public_network_access_enabled             = var.settings.public_network_access_enabled
  security_domain_key_vault_certificate_ids = var.settings.security_domain_key_vault_certificate_ids
  security_domain_quorum                    = var.settings.security_domain_quorum
  tags                                      = local.tags

  dynamic "network_acls" {
    for_each = var.settings.network_acls == null ? [] : [var.settings.network_acls]
    content {
      bypass         = network_acls.value.bypass
      default_action = network_acls.value.default_action
    }
  }

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]
    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
