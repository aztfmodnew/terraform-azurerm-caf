locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.global_settings.tags, {}) : {}, var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  key_vault_id = coalesce(
    var.settings.key_vault_id,
    try(var.remote_objects.keyvaults[coalesce(var.settings.key_vault_lz_key, try(var.client_config.landingzone_key, null))][var.settings.key_vault_key].id, null)
  )

  storage_account_id = coalesce(
    var.settings.storage_account_id,
    try(var.remote_objects.storage_accounts[coalesce(var.settings.storage_account_lz_key, try(var.client_config.landingzone_key, null))][var.settings.storage_account_key].id, null)
  )

  application_insights_id = try(coalesce(
    var.settings.application_insights_id,
    try(var.remote_objects.application_insights[coalesce(var.settings.application_insights_lz_key, try(var.client_config.landingzone_key, null))][var.settings.application_insights_key].id, null)
  ), null)

  container_registry_id = try(coalesce(
    var.settings.container_registry_id,
    try(var.remote_objects.azure_container_registries[coalesce(var.settings.container_registry_lz_key, try(var.client_config.landingzone_key, null))][var.settings.container_registry_key].id, null)
  ), null)
}
