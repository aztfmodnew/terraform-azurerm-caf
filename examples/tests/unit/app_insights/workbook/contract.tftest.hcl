mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  global_settings = {
    prefixes      = ["pre"]
    random_length = 3
    passthrough   = false
    use_slug      = true
    tags          = { global = "g", shared = "from-global" }
  }
  client_config = {
    landingzone_key = "local"
  }
  resource_group = {
    name     = "rg-from-object"
    location = "australiaeast"
    tags     = { rg = "r", shared = "from-rg" }
  }
  base_tags = true
  remote_objects = {
    managed_identities = {
      local = {
        mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/local-mi1" }
        mi2 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/local-mi2" }
      }
      remote = {
        mi3 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ManagedIdentity/userAssignedIdentities/remote-mi3" }
      }
    }
  }
}

run "passes_all_settings_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name                 = "11111111-2222-3333-4444-555555555555"
      display_name         = "My workbook"
      data_json            = "{\"version\":\"Notebook/1.0\",\"items\":[]}"
      source_id            = "/subscriptions/00000000-0000-0000-0000-000000000000/resourcegroups/rg/providers/microsoft.insights/components/appi"
      category             = "tsg"
      description          = "A workbook"
      storage_container_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Storage/storageAccounts/sa/blobServices/default/containers/wb"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1"]
      }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.name == "11111111-2222-3333-4444-555555555555" &&
      azurerm_application_insights_workbook.workbook.display_name == "My workbook" &&
      azurerm_application_insights_workbook.workbook.data_json == "{\"version\":\"Notebook/1.0\",\"items\":[]}" &&
      azurerm_application_insights_workbook.workbook.source_id == "/subscriptions/00000000-0000-0000-0000-000000000000/resourcegroups/rg/providers/microsoft.insights/components/appi" &&
      azurerm_application_insights_workbook.workbook.category == "tsg" &&
      azurerm_application_insights_workbook.workbook.description == "A workbook" &&
      endswith(azurerm_application_insights_workbook.workbook.storage_container_id, "/containers/wb")
    )
    error_message = "name must be used verbatim and every optional setting passed to the provider."
  }
}

run "uses_resource_group_object_for_location_and_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.location == "australiaeast" && azurerm_application_insights_workbook.workbook.resource_group_name == "rg-from-object"
    error_message = "location and resource_group_name must come from the resource group object."
  }
}

run "explicit_location_and_resource_group_name_win" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    location            = "westeurope"
    resource_group_name = "rg-override"
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.location == "westeurope" && azurerm_application_insights_workbook.workbook.resource_group_name == "rg-override"
    error_message = "Explicit location and resource_group_name inputs must override the resource group object."
  }
}

run "omitted_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.source_id == null &&
      azurerm_application_insights_workbook.workbook.category == null &&
      azurerm_application_insights_workbook.workbook.description == null &&
      azurerm_application_insights_workbook.workbook.storage_container_id == null &&
      length(azurerm_application_insights_workbook.workbook.identity) == 0 &&
      azurerm_application_insights_workbook.workbook.timeouts == null
    )
    error_message = "Omitted optional settings must be left to the provider."
  }
}

run "explicit_null_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name                 = "11111111-2222-3333-4444-555555555555"
      display_name         = "My workbook"
      data_json            = "{}"
      source_id            = null
      category             = null
      description          = null
      storage_container_id = null
      identity             = null
      tags                 = null
      timeouts             = null
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.source_id == null &&
      azurerm_application_insights_workbook.workbook.category == null &&
      azurerm_application_insights_workbook.workbook.description == null &&
      azurerm_application_insights_workbook.workbook.storage_container_id == null &&
      length(azurerm_application_insights_workbook.workbook.identity) == 0 &&
      azurerm_application_insights_workbook.workbook.timeouts == null
    )
    error_message = "Explicit null optional settings must behave like omitted values."
  }
}

run "merges_global_resource_group_and_settings_tags" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      tags         = { own = "o", shared = "from-settings" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.tags == tomap({ global = "g", rg = "r", own = "o", shared = "from-settings" })
    error_message = "Tags must merge global, resource group and settings tags with settings taking precedence."
  }
}

run "base_tags_disabled_uses_only_settings_tags" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    base_tags = false
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      tags         = { own = "o" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.tags == tomap({ own = "o" })
    error_message = "With base_tags disabled only settings tags must be applied."
  }
}

run "base_tags_disabled_without_settings_tags_plans" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    base_tags = false
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  assert {
    condition     = length(coalesce(azurerm_application_insights_workbook.workbook.tags, {})) == 0
    error_message = "Without any tags the workbook must plan with no tags."
  }
}

run "system_assigned_identity_has_no_identity_ids" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      identity     = { type = "SystemAssigned" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.identity[0].type == "SystemAssigned" && azurerm_application_insights_workbook.workbook.identity[0].identity_ids == null
    error_message = "SystemAssigned identity must not send identity_ids."
  }
}

run "user_assigned_identity_resolves_local_keys" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1", "mi2"]
      }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.identity[0].type == "UserAssigned" &&
      length(azurerm_application_insights_workbook.workbook.identity[0].identity_ids) == 2 &&
      anytrue([for id in azurerm_application_insights_workbook.workbook.identity[0].identity_ids : endswith(id, "/local-mi1")]) &&
      anytrue([for id in azurerm_application_insights_workbook.workbook.identity[0].identity_ids : endswith(id, "/local-mi2")])
    )
    error_message = "UserAssigned identity must resolve local managed_identity_keys."
  }
}

run "mixed_identity_resolves_local_and_remote_keys" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      identity = {
        type                  = "SystemAssigned, UserAssigned"
        managed_identity_keys = ["mi1"]
        remote = {
          remote = { managed_identity_keys = ["mi3"] }
        }
      }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.identity[0].type == "SystemAssigned, UserAssigned" &&
      length(azurerm_application_insights_workbook.workbook.identity[0].identity_ids) == 2 &&
      anytrue([for id in azurerm_application_insights_workbook.workbook.identity[0].identity_ids : endswith(id, "/local-mi1")]) &&
      anytrue([for id in azurerm_application_insights_workbook.workbook.identity[0].identity_ids : endswith(id, "/remote-mi3")])
    )
    error_message = "Mixed identity must resolve local and remote managed identity keys."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      timeouts     = { create = "40m", read = "6m", update = "41m", delete = "42m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook.workbook.timeouts.create == "40m" &&
      azurerm_application_insights_workbook.workbook.timeouts.read == "6m" &&
      azurerm_application_insights_workbook.workbook.timeouts.update == "41m" &&
      azurerm_application_insights_workbook.workbook.timeouts.delete == "42m"
    )
    error_message = "timeouts must be forwarded to the provider timeouts block."
  }
}

run "partial_timeouts_leave_other_operations_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      timeouts     = { update = "41m" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook.workbook.timeouts.update == "41m" && azurerm_application_insights_workbook.workbook.timeouts.create == null
    error_message = "Operations missing from timeouts must be null."
  }
}

run "rejects_uppercase_guid_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-55555555555A"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_non_guid_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "my-workbook"
      display_name = "My workbook"
      data_json    = "{}"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_invalid_data_json" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{not json"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_uppercase_source_id" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      source_id    = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.Insights/components/APPI"
    }
  }
  expect_failures = [var.settings]
}

run "rejects_unknown_identity_type" {
  command = plan
  module {
    source = "../modules/app_insights/workbook"
  }
  variables {
    settings = {
      name         = "11111111-2222-3333-4444-555555555555"
      display_name = "My workbook"
      data_json    = "{}"
      identity     = { type = "Bogus" }
    }
  }
  expect_failures = [var.settings]
}
