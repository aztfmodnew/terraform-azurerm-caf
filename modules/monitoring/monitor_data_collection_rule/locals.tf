locals {
  module_tag = {
    "module" = basename(abspath(path.module))
  }
  tags                = merge(var.base_tags ? try(var.resource_group.tags, {}) : {}, local.module_tag, try(var.settings.tags, {}))
  location            = coalesce(var.location, try(var.resource_group.location, null))
  resource_group_name = coalesce(var.resource_group_name, try(var.resource_group.name, null))

  data_collection_endpoint_id = try(coalesce(
    var.settings.data_collection_endpoint_id,
    try(var.remote_objects.monitor_data_collection_endpoints[coalesce(var.settings.data_collection_endpoint_lz_key, var.client_config.landingzone_key)][var.settings.data_collection_endpoint_key].id, null)
  ), null)
}
