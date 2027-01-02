locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.global_settings.tags, {}) : {}, var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  workspace_lz_key = try(coalesce(var.settings.log_analytics_lz_key, var.settings.lz_key, try(var.client_config.landingzone_key, null)), null)
  workspace_id = try(coalesce(
    var.settings.workspace_id,
    try(var.remote_objects.log_analytics[local.workspace_lz_key][var.settings.log_analytics_key].id, null)
  ), null)
  workspace_name = try(coalesce(
    var.settings.workspace_name,
    try(var.remote_objects.log_analytics[local.workspace_lz_key][var.settings.log_analytics_key].name, null)
  ), null)
}
