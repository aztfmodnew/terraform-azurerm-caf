resource "azurerm_application_insights_analytics_item" "analytics_item" {
  name                    = azurecaf_name.analytics_item.result
  application_insights_id = local.application_insights_id
  type                    = var.settings.type
  scope                   = var.settings.scope
  content                 = var.settings.content
  function_alias          = var.settings.function_alias

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]

    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }

  lifecycle {
    precondition {
      condition     = local.application_insights_id != null
      error_message = "The Application Insights parent could not be resolved. Set settings.application_insights_id, settings.application_insights = { key, lz_key }, or settings.application_insights_key to a key present in remote_objects.application_insights."
    }
  }
}
