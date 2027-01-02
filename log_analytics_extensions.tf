module "log_analytics_extensions" {
  source   = "./modules/log_analytics/log_analytics_extensions"
  for_each = local.shared_services.log_analytics_extensions

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    log_analytics      = local.combined_objects_log_analytics
    storage_accounts   = local.combined_objects_storage_accounts
    managed_identities = local.combined_objects_managed_identities
  }
}

output "log_analytics_extensions" {
  value = module.log_analytics_extensions
}
