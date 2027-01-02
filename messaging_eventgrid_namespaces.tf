module "eventgrid_namespaces" {
  source   = "./modules/messaging/eventgrid_namespace"
  for_each = local.messaging.eventgrid_namespaces

  global_settings   = local.global_settings
  client_config     = local.client_config
  settings          = each.value
  base_tags         = try(local.global_settings.inherit_tags, false)
  location          = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group    = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  private_endpoints = try(each.value.private_endpoints, {})
  vnets             = local.combined_objects_vnets
  virtual_subnets   = local.combined_objects_virtual_subnets
  private_dns       = local.combined_objects_private_dns
  remote_objects = {
    managed_identities = local.combined_objects_managed_identities
    diagnostics        = local.combined_diagnostics
  }
}

output "eventgrid_namespaces" {
  value = module.eventgrid_namespaces
}
