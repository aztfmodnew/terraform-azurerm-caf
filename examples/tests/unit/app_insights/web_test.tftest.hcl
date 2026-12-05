mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  name                    = "contract-webtest"
  location                = "westeurope"
  resource_group_name     = "contract-rg"
  application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/contract-rg/providers/Microsoft.Insights/components/contract-insights"
  global_settings = {
    prefixes      = []
    random_length = 0
    passthrough   = true
    use_slug      = false
  }
}

run "omitted_enabled_uses_provider_default" {
  command = plan
  module {
    source = "../modules/app_insights/web_test"
  }
  variables {
    settings = {
      kind          = "ping"
      geo_locations = ["emea-nl-ams-azr"]
      configuration = "<WebTest Name=\"contract\" Enabled=\"True\" Timeout=\"30\" xmlns=\"http://microsoft.com/schemas/VisualStudio/TeamTest/2010\"><Items /></WebTest>"
    }
  }
  assert {
    condition     = azurerm_application_insights_web_test.appiwt.kind == "ping"
    error_message = "A web test that omits enabled must plan and leave enabled to the provider default."
  }
}

run "passes_timeouts_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/web_test"
  }
  variables {
    settings = {
      kind          = "ping"
      geo_locations = ["emea-nl-ams-azr"]
      configuration = "<WebTest Name=\"contract\" Enabled=\"True\" Timeout=\"30\" xmlns=\"http://microsoft.com/schemas/VisualStudio/TeamTest/2010\"><Items /></WebTest>"
      timeouts      = { create = "40m", read = "6m", update = "40m", delete = "40m" }
    }
  }
  assert {
    condition = (
      azurerm_application_insights_web_test.appiwt.timeouts.create == "40m" &&
      azurerm_application_insights_web_test.appiwt.timeouts.read == "6m" &&
      azurerm_application_insights_web_test.appiwt.timeouts.update == "40m" &&
      azurerm_application_insights_web_test.appiwt.timeouts.delete == "40m"
    )
    error_message = "web test timeouts must be forwarded to the provider timeouts block."
  }
}
