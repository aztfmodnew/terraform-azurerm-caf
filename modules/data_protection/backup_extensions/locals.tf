locals {
  vault_lz_key = try(coalesce(var.settings.backup_vault_lz_key, var.settings.lz_key, try(var.client_config.landingzone_key, null)), null)

  vault_id = coalesce(
    var.settings.backup_vault_id,
    try(var.remote_objects.backup_vaults[local.vault_lz_key][var.settings.backup_vault_key].id, null)
  )

  vault_name = try(coalesce(
    var.settings.backup_vault_name,
    try(var.remote_objects.backup_vaults[local.vault_lz_key][var.settings.backup_vault_key].name, null)
  ), null)

  resource_group_name = try(coalesce(
    var.resource_group_name,
    try(var.resource_group.name, null),
    try(var.remote_objects.backup_vaults[local.vault_lz_key][var.settings.backup_vault_key].resource_group_name, null)
  ), null)

  location = try(coalesce(
    var.location,
    try(var.resource_group.location, null),
    try(var.remote_objects.backup_vaults[local.vault_lz_key][var.settings.backup_vault_key].location, null)
  ), null)
}
