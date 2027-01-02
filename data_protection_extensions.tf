module "data_protection_resource_guards" {
  source   = "./modules/data_protection/resource_guard"
  for_each = local.data_protection.data_protection_resource_guards

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    backup_vaults = local.combined_objects_backup_vaults
  }
}

output "data_protection_resource_guards" {
  value = module.data_protection_resource_guards
}

module "data_protection_backup_extensions" {
  source   = "./modules/data_protection/backup_extensions"
  for_each = local.data_protection.data_protection_backup_extensions

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : try(local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location, null)
  resource_group  = try(local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)], null)
  remote_objects = {
    backup_vaults               = local.combined_objects_backup_vaults
    aks_clusters                = local.combined_objects_aks_clusters
    postgresql_flexible_servers = local.combined_objects_postgresql_flexible_servers
    mysql_flexible_servers      = local.combined_objects_mysql_flexible_servers
    cosmos_dbs                  = local.combined_objects_cosmos_dbs
    storage_accounts            = local.combined_objects_storage_accounts
  }
}

output "data_protection_backup_extensions" {
  value = module.data_protection_backup_extensions
}
