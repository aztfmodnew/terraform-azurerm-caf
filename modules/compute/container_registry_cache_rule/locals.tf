locals {
  container_registry_id = coalesce(
    var.settings.container_registry_id,
    try(var.remote_objects.azure_container_registries[coalesce(var.settings.container_registry_lz_key, var.settings.lz_key, var.client_config.landingzone_key)][var.settings.container_registry_key].id, null)
  )
}
