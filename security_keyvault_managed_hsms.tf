module "keyvault_managed_hsms" {
  source   = "./modules/security/keyvault_managed_hsm"
  for_each = local.security.keyvault_managed_hsms

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    diagnostics = local.combined_diagnostics
  }
}

output "keyvault_managed_hsms" {
  value = module.keyvault_managed_hsms
}
