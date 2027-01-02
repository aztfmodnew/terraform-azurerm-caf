locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  container_app_environment_id = coalesce(
    var.container_app_environment_id,
    var.settings.container_app_environment_id,
    try(var.remote_objects.container_app_environments[coalesce(var.settings.container_app_environment_lz_key, var.settings.lz_key, var.client_config.landingzone_key)][var.settings.container_app_environment_key].id, null)
  )
}
