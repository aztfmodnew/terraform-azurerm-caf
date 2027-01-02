resource "azurerm_container_registry_credential_set" "credential_set" {
  count                 = var.settings.credential_set != null ? 1 : 0
  name                  = azurecaf_name.credential_set[0].result
  container_registry_id = local.container_registry_id
  login_server          = var.settings.credential_set.login_server

  identity {
    type = var.settings.credential_set.identity.type
  }

  authentication_credentials {
    username_secret_id = var.settings.credential_set.authentication_credentials.username_secret_id
    password_secret_id = var.settings.credential_set.authentication_credentials.password_secret_id
  }
}

resource "azurerm_container_registry_cache_rule" "cache_rule" {
  name                  = azurecaf_name.cache_rule.result
  container_registry_id = local.container_registry_id
  source_repo           = var.settings.source_repo
  target_repo           = var.settings.target_repo
  credential_set_id     = try(coalesce(var.settings.credential_set_id, try(azurerm_container_registry_credential_set.credential_set[0].id, null)), null)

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
