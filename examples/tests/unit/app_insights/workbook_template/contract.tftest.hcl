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
}

run "passes_all_settings_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{\"version\":\"Notebook/1.0\",\"items\":[]}"
      author        = "ops"
      localized     = "{\"en\":[]}"
      priority      = 5
      galleries = [
        { name = "Gallery A", category = "Cat A", order = 10, resource_type = "microsoft.insights/components", type = "tsg" },
        { name = "Gallery B", category = "Cat B" }
      ]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.template_data == "{\"version\":\"Notebook/1.0\",\"items\":[]}" &&
      azurerm_application_insights_workbook_template.workbook_template.author == "ops" &&
      azurerm_application_insights_workbook_template.workbook_template.localized == "{\"en\":[]}" &&
      azurerm_application_insights_workbook_template.workbook_template.priority == 5 &&
      length(azurerm_application_insights_workbook_template.workbook_template.galleries) == 2
    )
    error_message = "template_data, author, localized, priority and galleries must be passed to the provider."
  }
}

run "passes_gallery_attributes_in_order" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries = [
        { name = "Gallery A", category = "Cat A", order = 10, resource_type = "microsoft.insights/components", type = "tsg" },
        { name = "Gallery B", category = "Cat B" }
      ]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].name == "Gallery A" &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].category == "Cat A" &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].order == 10 &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].resource_type == "microsoft.insights/components" &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].type == "tsg" &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[1].name == "Gallery B" &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[1].category == "Cat B"
    )
    error_message = "Every gallery attribute must be passed to the provider in list order."
  }
}

run "omitted_gallery_optionals_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].order == null &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].resource_type == null &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].type == null
    )
    error_message = "Omitted gallery order, resource_type and type must be left to the provider."
  }
}

run "explicit_null_gallery_optionals_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B", order = null, resource_type = null, type = null }]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].order == null &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].resource_type == null &&
      azurerm_application_insights_workbook_template.workbook_template.galleries[0].type == null
    )
    error_message = "Explicit null gallery optionals must behave like omitted values."
  }
}

run "zero_gallery_order_is_passed_through" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      priority      = 0
      galleries     = [{ name = "Gallery B", category = "Cat B", order = 0 }]
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.galleries[0].order == 0 && azurerm_application_insights_workbook_template.workbook_template.priority == 0
    error_message = "An explicit zero must not be replaced by a default."
  }
}

run "omitted_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.author == null &&
      azurerm_application_insights_workbook_template.workbook_template.localized == null &&
      azurerm_application_insights_workbook_template.workbook_template.priority == null &&
      azurerm_application_insights_workbook_template.workbook_template.timeouts == null
    )
    error_message = "Omitted optional settings must be left to the provider."
  }
}

run "explicit_null_optional_settings_are_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
      author        = null
      localized     = null
      priority      = null
      tags          = null
      timeouts      = null
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.author == null &&
      azurerm_application_insights_workbook_template.workbook_template.localized == null &&
      azurerm_application_insights_workbook_template.workbook_template.priority == null &&
      azurerm_application_insights_workbook_template.workbook_template.timeouts == null
    )
    error_message = "Explicit null optional settings must behave like omitted values."
  }
}

run "uses_resource_group_object_for_location_and_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.location == "australiaeast" && azurerm_application_insights_workbook_template.workbook_template.resource_group_name == "rg-from-object"
    error_message = "location and resource_group_name must come from the resource group object."
  }
}

run "explicit_location_and_resource_group_name_win" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    location            = "westeurope"
    resource_group_name = "rg-override"
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.location == "westeurope" && azurerm_application_insights_workbook_template.workbook_template.resource_group_name == "rg-override"
    error_message = "Explicit location and resource_group_name inputs must override the resource group object."
  }
}

run "merges_global_resource_group_and_settings_tags" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
      tags          = { own = "o", shared = "from-settings" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.tags == tomap({ global = "g", rg = "r", own = "o", shared = "from-settings" })
    error_message = "Tags must merge global, resource group and settings tags with settings taking precedence."
  }
}

run "base_tags_disabled_uses_only_settings_tags" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    base_tags = false
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
      tags          = { own = "o" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.tags == tomap({ own = "o" })
    error_message = "With base_tags disabled only settings tags must be applied."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
      timeouts      = { create = "40m", read = "6m", update = "41m", delete = "42m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_workbook_template.workbook_template.timeouts.create == "40m" &&
      azurerm_application_insights_workbook_template.workbook_template.timeouts.read == "6m" &&
      azurerm_application_insights_workbook_template.workbook_template.timeouts.update == "41m" &&
      azurerm_application_insights_workbook_template.workbook_template.timeouts.delete == "42m"
    )
    error_message = "timeouts must be forwarded to the provider timeouts block."
  }
}

run "partial_timeouts_leave_other_operations_null" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
      timeouts      = { delete = "42m" }
    }
  }
  assert {
    condition     = azurerm_application_insights_workbook_template.workbook_template.timeouts.delete == "42m" && azurerm_application_insights_workbook_template.workbook_template.timeouts.create == null
    error_message = "Operations missing from timeouts must be null."
  }
}

run "uses_caf_naming_with_global_settings" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition = (
      azurecaf_name.workbook_template.name == "template" &&
      azurecaf_name.workbook_template.resource_type == "azurerm_application_insights_workbook_template" &&
      azurecaf_name.workbook_template.passthrough == false &&
      azurecaf_name.workbook_template.random_length == 3 &&
      azurecaf_name.workbook_template.use_slug == true &&
      azurecaf_name.workbook_template.clean_input == true
    )
    error_message = "The name must be generated by azurecaf using the global naming settings."
  }
}

run "name_override_is_used_as_exact_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      name_override = "Exact Template Name"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition     = azurecaf_name.workbook_template.name == "Exact Template Name" && azurecaf_name.workbook_template.passthrough == true
    error_message = "name_override must be passed through azurecaf without CAF decoration."
  }
}

run "null_name_override_uses_caf_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      name_override = null
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition     = azurecaf_name.workbook_template.name == "template" && azurecaf_name.workbook_template.passthrough == false
    error_message = "A null name_override must behave like an omitted one."
  }
}

run "accepts_80_character_name_boundary" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "12345678901234567890123456789012345678901234567890123456789012345678901234567890"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  assert {
    condition     = length(azurecaf_name.workbook_template.name) == 80
    error_message = "A name of exactly 80 characters must be accepted."
  }
}

run "rejects_empty_name" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = ""
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  expect_failures = [var.settings]
}

run "rejects_name_longer_than_80_characters" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "123456789012345678901234567890123456789012345678901234567890123456789012345678901"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  expect_failures = [var.settings]
}

run "rejects_name_override_longer_than_80_characters" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      name_override = "123456789012345678901234567890123456789012345678901234567890123456789012345678901"
      template_data = "{}"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  expect_failures = [var.settings]
}

run "rejects_invalid_template_data" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{not json"
      galleries     = [{ name = "Gallery B", category = "Cat B" }]
    }
  }
  expect_failures = [var.settings]
}

run "rejects_empty_galleries" {
  command = plan
  module {
    source = "../modules/app_insights/workbook_template"
  }
  variables {
    settings = {
      name          = "template"
      template_data = "{}"
      galleries     = []
    }
  }
  expect_failures = [var.settings]
}
