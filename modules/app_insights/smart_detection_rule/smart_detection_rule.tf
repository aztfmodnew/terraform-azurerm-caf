resource "azurerm_application_insights_smart_detection_rule" "smart_detection_rule" {
  name                               = var.settings.name
  application_insights_id            = local.application_insights_id
  enabled                            = var.settings.enabled
  send_emails_to_subscription_owners = var.settings.send_emails_to_subscription_owners
  additional_email_recipients        = var.settings.additional_email_recipients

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
