locals {
  application_insights_lz_key = coalesce(try(var.settings.application_insights.lz_key, null), var.client_config.landingzone_key)

  application_insights_id = try(coalesce(
    try(var.settings.application_insights_id, null),
    try(var.remote_objects.application_insights[local.application_insights_lz_key][var.settings.application_insights.key].id, null),
    try(var.remote_objects.application_insights[local.application_insights_lz_key][var.settings.application_insights_key].id, null)
  ), null)
}
