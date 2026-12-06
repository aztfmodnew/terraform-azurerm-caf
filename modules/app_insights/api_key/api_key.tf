resource "azurerm_application_insights_api_key" "api_key" {
  name                    = azurecaf_name.api_key.result
  application_insights_id = local.application_insights_id
  read_permissions        = var.settings.read_permissions
  write_permissions       = var.settings.write_permissions

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]

    content {
      create = timeouts.value.create
      read   = timeouts.value.read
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
