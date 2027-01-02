module "ai_foundry" {
  source   = "./modules/cognitive_services/ai_foundry"
  for_each = local.cognitive_services.ai_foundry

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  base_tags       = try(local.global_settings.inherit_tags, false)
  location        = can(local.global_settings.regions[each.value.region]) ? local.global_settings.regions[each.value.region] : local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group.key, each.value.resource_group_key)].location
  resource_group  = local.combined_objects_resource_groups[try(each.value.resource_group.lz_key, local.client_config.landingzone_key)][try(each.value.resource_group_key, each.value.resource_group.key)]
  remote_objects = {
    managed_identities         = local.combined_objects_managed_identities
    keyvaults                  = local.combined_objects_keyvaults
    storage_accounts           = local.combined_objects_storage_accounts
    application_insights       = local.combined_objects_application_insights
    azure_container_registries = local.combined_objects_container_registry
    diagnostics                = local.combined_diagnostics
  }
}

output "ai_foundry" {
  value = module.ai_foundry
}
