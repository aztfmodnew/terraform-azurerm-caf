mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  global_settings = {
    prefixes      = ["pre"]
    random_length = 3
    passthrough   = false
    use_slug      = true
  }
  client_config = {
    landingzone_key = "local"
  }
  remote_objects = {
    application_insights = {
      local = {
        appi = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/local-appi" }
      }
      remote = {
        appi = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/remote-appi" }
      }
    }
  }
}

run "resolves_direct_id_before_keys" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
      application_insights     = { key = "appi" }
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    error_message = "An explicit application_insights_id must win over key-based references."
  }
}

run "resolves_application_insights_object_in_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                 = "Slow page load time"
      application_insights = { key = "appi" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id, "/local-appi")
    error_message = "application_insights.key must resolve in the current landing zone."
  }
}

run "resolves_application_insights_object_in_remote_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                 = "Slow page load time"
      application_insights = { key = "appi", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id, "/remote-appi")
    error_message = "application_insights.lz_key must select the remote landing zone."
  }
}

run "explicit_null_lz_key_falls_back_to_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                 = "Slow page load time"
      application_insights = { key = "appi", lz_key = null }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id, "/local-appi")
    error_message = "A null application_insights.lz_key must fall back to the current landing zone."
  }
}

run "resolves_application_insights_key_shortcut" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id, "/local-appi")
    error_message = "application_insights_key must resolve in the current landing zone."
  }
}

run "application_insights_key_shortcut_uses_object_lz_key" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "appi"
      application_insights     = { key = "missing", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_smart_detection_rule.smart_detection_rule.application_insights_id, "/remote-appi")
    error_message = "application_insights_key must honour application_insights.lz_key when the object key does not resolve."
  }
}

run "uses_name_verbatim_and_passes_settings" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                               = "Long dependency duration"
      application_insights_key           = "appi"
      enabled                            = false
      send_emails_to_subscription_owners = false
      additional_email_recipients        = ["ops@example.com", "dev@example.com"]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.name == "Long dependency duration" &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.enabled == false &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.send_emails_to_subscription_owners == false &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.additional_email_recipients == toset(["ops@example.com", "dev@example.com"])
    )
    error_message = "name must be used verbatim and enabled, send_emails_to_subscription_owners and additional_email_recipients passed to the provider."
  }
}

run "explicit_true_values_are_passed" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                               = "Slow page load time"
      application_insights_key           = "appi"
      enabled                            = true
      send_emails_to_subscription_owners = true
    }
  }
  assert {
    condition     = azurerm_application_insights_smart_detection_rule.smart_detection_rule.enabled == true && azurerm_application_insights_smart_detection_rule.smart_detection_rule.send_emails_to_subscription_owners == true
    error_message = "Explicit true values must be passed to the provider."
  }
}

run "omitted_optional_settings_leave_provider_defaults" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "appi"
    }
  }
  assert {
    condition = (
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.additional_email_recipients == null &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts == null
    )
    error_message = "Omitted additional_email_recipients and timeouts must not be sent to the provider; enabled and send_emails_to_subscription_owners are left to the provider default."
  }
}

run "explicit_null_optional_settings_leave_provider_defaults" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                               = "Slow page load time"
      application_insights_key           = "appi"
      enabled                            = null
      send_emails_to_subscription_owners = null
      additional_email_recipients        = null
      timeouts                           = null
    }
  }
  assert {
    condition = (
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.additional_email_recipients == null &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts == null
    )
    error_message = "Explicit null optional settings must behave like omitted values."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "appi"
      timeouts                 = { create = "40m", read = "6m", update = "41m", delete = "42m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.create == "40m" &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.read == "6m" &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.update == "41m" &&
      azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.delete == "42m"
    )
    error_message = "timeouts must be forwarded to the provider timeouts block."
  }
}

run "partial_timeouts_leave_other_operations_null" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "appi"
      timeouts                 = { update = "41m" }
    }
  }
  assert {
    condition     = azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.update == "41m" && azurerm_application_insights_smart_detection_rule.smart_detection_rule.timeouts.create == null
    error_message = "Operations missing from timeouts must be null."
  }
}

run "missing_parent_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name = "Slow page load time"
    }
  }
  expect_failures = [azurerm_application_insights_smart_detection_rule.smart_detection_rule]
}

run "unresolved_key_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Slow page load time"
      application_insights_key = "does_not_exist"
    }
  }
  expect_failures = [azurerm_application_insights_smart_detection_rule.smart_detection_rule]
}

run "rejects_unknown_rule_name" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "Not a built-in rule"
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_rule_name_with_wrong_case" {
  command = plan
  module {
    source = "../modules/app_insights/smart_detection_rule"
  }
  variables {
    settings = {
      name                     = "slow page load time"
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}
