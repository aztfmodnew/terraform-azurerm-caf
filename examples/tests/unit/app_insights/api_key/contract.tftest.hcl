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
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_id  = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
      application_insights     = { key = "appi" }
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurerm_application_insights_api_key.api_key.application_insights_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/direct"
    error_message = "An explicit application_insights_id must win over key-based references."
  }
}

run "resolves_application_insights_object_in_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                 = "key"
      read_permissions     = ["api"]
      application_insights = { key = "appi" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_api_key.api_key.application_insights_id, "/local-appi")
    error_message = "application_insights.key must resolve in the current landing zone."
  }
}

run "resolves_application_insights_object_in_remote_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                 = "key"
      read_permissions     = ["api"]
      application_insights = { key = "appi", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_api_key.api_key.application_insights_id, "/remote-appi")
    error_message = "application_insights.lz_key must select the remote landing zone."
  }
}

run "explicit_null_lz_key_falls_back_to_current_landing_zone" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                 = "key"
      read_permissions     = ["api"]
      application_insights = { key = "appi", lz_key = null }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_api_key.api_key.application_insights_id, "/local-appi")
    error_message = "A null application_insights.lz_key must fall back to the current landing zone."
  }
}

run "resolves_application_insights_key_shortcut" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_api_key.api_key.application_insights_id, "/local-appi")
    error_message = "application_insights_key must resolve in the current landing zone."
  }
}

run "application_insights_key_shortcut_uses_object_lz_key" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
      application_insights     = { key = "missing", lz_key = "remote" }
    }
  }
  assert {
    condition     = endswith(azurerm_application_insights_api_key.api_key.application_insights_id, "/remote-appi")
    error_message = "application_insights_key must honour application_insights.lz_key when the object key does not resolve."
  }
}

run "passes_all_read_permissions_and_write_permissions" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["agentconfig", "aggregate", "api", "draft", "extendqueries", "search"]
      write_permissions        = ["annotations"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition = (
      azurerm_application_insights_api_key.api_key.read_permissions == toset(["agentconfig", "aggregate", "api", "draft", "extendqueries", "search"]) &&
      azurerm_application_insights_api_key.api_key.write_permissions == toset(["annotations"])
    )
    error_message = "read_permissions and write_permissions must be passed to the provider."
  }
}

run "read_only_permissions_leave_write_permissions_null" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurerm_application_insights_api_key.api_key.write_permissions == null && azurerm_application_insights_api_key.api_key.timeouts == null
    error_message = "Omitted write_permissions and timeouts must not be sent to the provider."
  }
}

run "write_only_permissions_leave_read_permissions_null" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = null
      write_permissions        = ["annotations"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurerm_application_insights_api_key.api_key.read_permissions == null && azurerm_application_insights_api_key.api_key.write_permissions == toset(["annotations"])
    error_message = "A null read_permissions must behave like omitted and write-only keys must be valid."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
      timeouts                 = { create = "40m", read = "6m", delete = "42m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_api_key.api_key.timeouts.create == "40m" &&
      azurerm_application_insights_api_key.api_key.timeouts.read == "6m" &&
      azurerm_application_insights_api_key.api_key.timeouts.delete == "42m"
    )
    error_message = "timeouts must be forwarded to the provider timeouts block."
  }
}

run "partial_timeouts_leave_other_operations_null" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
      timeouts                 = { delete = "42m" }
    }
  }
  assert {
    condition     = azurerm_application_insights_api_key.api_key.timeouts.delete == "42m" && azurerm_application_insights_api_key.api_key.timeouts.create == null
    error_message = "Operations missing from timeouts must be null."
  }
}

run "uses_caf_naming_with_global_settings" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition = (
      azurecaf_name.api_key.name == "key" &&
      azurecaf_name.api_key.resource_type == "azurerm_application_insights_api_key" &&
      azurecaf_name.api_key.passthrough == false &&
      azurecaf_name.api_key.random_length == 3 &&
      azurecaf_name.api_key.use_slug == true &&
      azurecaf_name.api_key.clean_input == true
    )
    error_message = "The name must be generated by azurecaf using the global naming settings."
  }
}

run "name_override_is_used_as_exact_name" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      name_override            = "Exact Key Name"
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurecaf_name.api_key.name == "Exact Key Name" && azurecaf_name.api_key.passthrough == true
    error_message = "name_override must be passed through azurecaf without CAF decoration."
  }
}

run "null_name_override_uses_caf_name" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      name_override            = null
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  assert {
    condition     = azurecaf_name.api_key.name == "key" && azurecaf_name.api_key.passthrough == false
    error_message = "A null name_override must behave like an omitted one."
  }
}

run "missing_parent_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name             = "key"
      read_permissions = ["api"]
    }
  }
  expect_failures = [azurerm_application_insights_api_key.api_key]
}

run "unresolved_key_fails_with_clear_precondition" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      application_insights_key = "does_not_exist"
    }
  }
  expect_failures = [azurerm_application_insights_api_key.api_key]
}

run "rejects_omitted_permissions" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_empty_permission_sets" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = []
      write_permissions        = []
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_unknown_read_permission" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api", "bogus"]
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_read_permission_with_wrong_case" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["Search"]
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_unknown_write_permission" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      read_permissions         = ["api"]
      write_permissions        = ["bogus"]
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_empty_name_override" {
  command = plan
  module {
    source = "../modules/app_insights/api_key"
  }
  variables {
    settings = {
      name                     = "key"
      name_override            = ""
      read_permissions         = ["api"]
      application_insights_key = "appi"
    }
  }
  expect_failures = [var.settings]
}
