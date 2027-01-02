module "container_registry_cache_rules" {
  source   = "./modules/compute/container_registry_cache_rule"
  for_each = local.compute.container_registry_cache_rules

  global_settings = local.global_settings
  client_config   = local.client_config
  settings        = each.value
  remote_objects = {
    azure_container_registries = local.combined_objects_container_registry
  }
}

output "container_registry_cache_rules" {
  value = module.container_registry_cache_rules
}
