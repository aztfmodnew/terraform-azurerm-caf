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
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                     = "item"
      type                     = "query"
      scope                    = "shared"
      content                  = "requests | take 1"
      application_insights_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
      application_insights     = { key = "appi" }
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurerm_application_insights_analytics_item.analytics_item.application_insights_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    error_message = "An explicit application_insights_id must win over key-based references."
  }
}

run "resolves_application_insights_object_in_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                 = "item"
      type                 = "query"
      scope                = "shared"
      content              = "requests | take 1"
      application_insights = { key = "appi" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_analytics_item.analytics_item.application_insights_id, "/local-appi")
    error_message = "application_insights.key must resolve in the current landing zone."
  }
}

run "resolves_application_insights_object_in_remote_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                 = "item"
      type                 = "query"
      scope                = "shared"
      content              = "requests | take 1"
      application_insights = { key = "appi", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_analytics_item.analytics_item.application_insights_id, "/remote-appi")
    error_message = "application_insights.lz_key must select the remote landing zone."
  }
}

run "explicit_null_lz_key_falls_back_to_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                 = "item"
      type                 = "query"
      scope                = "shared"
      content              = "requests | take 1"
      application_insights = { key = "appi", lz_key = null }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_analytics_item.analytics_item.application_insights_id, "/local-appi")
    error_message = "A null application_insights.lz_key must fall back to the current landing zone."
  }
}

run "resolves_application_insights_key_shortcut" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                     = "item"
      type                     = "query"
      scope                    = "shared"
      content                  = "requests | take 1"
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_analytics_item.analytics_item.application_insights_id, "/local-appi")
    error_message = "application_insights_key must resolve in the current landing zone."
  }
}

run "application_insights_key_shortcut_uses_object_lz_key" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                     = "item"
      type                     = "query"
      scope                    = "shared"
      content                  = "requests | take 1"
      application_insights_key = "appi"
      application_insights     = { key = "missing", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_analytics_item.analytics_item.application_insights_id, "/remote-appi")
    error_message = "application_insights_key must honour application_insights.lz_key when the object key does not resolve."
  }
}

run "passes_function_settings_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "function"
      scope                   = "shared"
      content                 = "requests | take 1"
      function_alias          = "myfunc"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition = (
      azurerm_application_insights_analytics_item.analytics_item.type == "function" &&
      azurerm_application_insights_analytics_item.analytics_item.scope == "shared" &&
      azurerm_application_insights_analytics_item.analytics_item.content == "requests | take 1" &&
      azurerm_application_insights_analytics_item.analytics_item.function_alias == "myfunc"
    )
    error_message = "type, scope, content and function_alias must be passed to the provider."
  }
}

run "omitted_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "user"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition     = azurerm_application_insights_analytics_item.analytics_item.function_alias == null && azurerm_application_insights_analytics_item.analytics_item.timeouts == null
    error_message = "Omitted function_alias and timeouts must not be sent to the provider."
  }
}

run "explicit_null_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "user"
      content                 = "requests | take 1"
      function_alias          = null
      timeouts                = null
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition     = azurerm_application_insights_analytics_item.analytics_item.function_alias == null && azurerm_application_insights_analytics_item.analytics_item.timeouts == null
    error_message = "Explicit null function_alias and timeouts must behave like omitted values."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
      timeouts                = { create = "40m", read = "6m", update = "41m", delete = "42m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_analytics_item.analytics_item.timeouts.create == "40m" &&
      azurerm_application_insights_analytics_item.analytics_item.timeouts.read == "6m" &&
      azurerm_application_insights_analytics_item.analytics_item.timeouts.update == "41m" &&
      azurerm_application_insights_analytics_item.analytics_item.timeouts.delete == "42m"
    )
    error_message = "timeouts must be forwarded to the provider timeouts block."
  }
}

run "partial_timeouts_leave_other_operations_null" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
      timeouts                = { create = "40m" }
    }
  }
  assert {
    condition     = azurerm_application_insights_analytics_item.analytics_item.timeouts.create == "40m" && azurerm_application_insights_analytics_item.analytics_item.timeouts.read == null
    error_message = "Operations missing from timeouts must be null."
  }
}

run "uses_caf_naming_with_global_settings" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition = (
      azurecaf_name.analytics_item.name == "item" &&
      azurecaf_name.analytics_item.resource_type == "azurerm_application_insights_analytics_item" &&
      azurecaf_name.analytics_item.passthrough == false &&
      azurecaf_name.analytics_item.random_length == 3 &&
      azurecaf_name.analytics_item.use_slug == true &&
      azurecaf_name.analytics_item.clean_input == true
    )
    error_message = "The name must be generated by azurecaf using the global naming settings."
  }
}

run "name_override_is_used_as_exact_name" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      name_override           = "Exact Item Name"
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition     = azurecaf_name.analytics_item.name == "Exact Item Name" && azurecaf_name.analytics_item.passthrough == true
    error_message = "name_override must be passed through azurecaf without CAF decoration."
  }
}

run "null_name_override_uses_caf_name" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      name_override           = null
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  assert {
    condition     = azurecaf_name.analytics_item.name == "item" && azurecaf_name.analytics_item.passthrough == false
    error_message = "A null name_override must behave like an omitted one."
  }
}

run "missing_parent_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name    = "item"
      type    = "query"
      scope   = "shared"
      content = "requests | take 1"
    }
  }
  expect_failures = [azurerm_application_insights_analytics_item.analytics_item]
}

run "unresolved_key_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                     = "item"
      type                     = "query"
      scope                    = "shared"
      content                  = "requests | take 1"
      application_insights_key = "does_not_exist"
    }
  }
  expect_failures = [azurerm_application_insights_analytics_item.analytics_item]
}

run "rejects_unknown_type" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "bogus"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_unknown_scope" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "query"
      scope                   = "bogus"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_function_without_alias" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "function"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_function_with_user_scope" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      type                    = "function"
      scope                   = "user"
      content                 = "requests | take 1"
      function_alias          = "myfunc"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_empty_name_override" {
  command = plan
  module {
    source = "../modules/app_insights/analytics_item"
  }
  variables {
    settings = {
      name                    = "item"
      name_override           = ""
      type                    = "query"
      scope                   = "shared"
      content                 = "requests | take 1"
      application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    }
  }
  expect_failures = [var.settings]
}
