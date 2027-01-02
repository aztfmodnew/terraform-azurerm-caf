locals {
  data_collection_rule_id = try(coalesce(
    var.settings.data_collection_rule_id,
    try(var.remote_objects.monitor_data_collection_rules[coalesce(var.settings.data_collection_rule_lz_key, var.client_config.landingzone_key)][var.settings.data_collection_rule_key].id, null)
  ), null)

  data_collection_endpoint_id = try(coalesce(
    var.settings.data_collection_endpoint_id,
    try(var.remote_objects.monitor_data_collection_endpoints[coalesce(var.settings.data_collection_endpoint_lz_key, var.client_config.landingzone_key)][var.settings.data_collection_endpoint_key].id, null)
  ), null)
}
