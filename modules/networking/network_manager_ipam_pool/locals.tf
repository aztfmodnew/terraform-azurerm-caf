locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags     = merge(var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location = coalesce(var.location, try(var.resource_group.location, null))

  network_manager_id = coalesce(
    var.settings.network_manager_id,
    try(var.remote_objects.network_managers[coalesce(var.settings.network_manager_lz_key, var.settings.lz_key, var.client_config.landingzone_key)][var.settings.network_manager_key].id, null)
  )
}
