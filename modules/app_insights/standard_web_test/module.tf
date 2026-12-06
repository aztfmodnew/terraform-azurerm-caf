# The CAF name keeps the classic web test resource type: the slug (and so the physical name) of the tests
# created by the previous AzAPI implementation is preserved.
resource "azurecaf_name" "appiwt" {
  name          = var.name
  resource_type = "azurerm_application_insights_web_test"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_application_insights_standard_web_test" "appiwt" {
  name                    = azurecaf_name.appiwt.result
  location                = var.location
  resource_group_name     = local.resource_group_name
  application_insights_id = var.application_insights_id
  geo_locations           = var.settings.geo_locations
  description             = var.settings.description
  enabled                 = var.settings.enabled
  frequency               = var.settings.frequency
  timeout                 = var.settings.timeout
  retry_enabled           = var.settings.retry_enabled
  tags                    = local.tags

  request {
    url                              = var.settings.request_url
    http_verb                        = var.settings.http_verb
    body                             = var.settings.request_body
    follow_redirects_enabled         = var.settings.follow_redirects
    parse_dependent_requests_enabled = var.settings.parse_dependent_requests

    dynamic "header" {
      for_each = var.settings.request_headers == null ? [] : var.settings.request_headers

      content {
        name  = header.value.key
        value = header.value.value
      }
    }
  }

  validation_rules {
    expected_status_code        = var.settings.expected_http_status_code
    ignore_status_code          = var.settings.ignore_http_status_code
    ssl_check_enabled           = var.settings.ssl_check_enabled
    ssl_cert_remaining_lifetime = var.settings.ssl_cert_remaining_lifetime_check

    dynamic "content" {
      for_each = var.settings.content_validation == null ? [] : [var.settings.content_validation]

      content {
        content_match      = content.value.ContentMatch
        ignore_case        = content.value.IgnoreCase
        pass_if_text_found = content.value.PassIfTextFound
      }
    }
  }

  dynamic "timeouts" {
    for_each = try(var.settings.timeouts, null) == null ? [] : [var.settings.timeouts]

    content {
      create = try(timeouts.value.create, null)
      read   = try(timeouts.value.read, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}
