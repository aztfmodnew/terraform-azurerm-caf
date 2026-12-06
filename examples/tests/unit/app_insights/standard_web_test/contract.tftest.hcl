mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  name                    = "contract-standard-test"
  location                = "westeurope"
  resource_group_name     = "contract-rg"
  application_insights_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/contract-rg/providers/Microsoft.Insights/components/contract"
  global_settings = {
    prefixes      = []
    random_length = 0
    passthrough   = true
    use_slug      = false
  }
}

run "preserves_defaults_and_leaves_hidden_link_to_provider" {
  command = plan
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url   = "https://example.invalid"
      geo_locations = ["emea-nl-ams-azr"]
    }
  }
  assert {
    condition = (
      azurerm_application_insights_standard_web_test.appiwt.resource_group_name == "contract-rg" &&
      azurerm_application_insights_standard_web_test.appiwt.application_insights_id == var.application_insights_id &&
      azurerm_application_insights_standard_web_test.appiwt.enabled &&
      azurerm_application_insights_standard_web_test.appiwt.retry_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.frequency == 300 &&
      azurerm_application_insights_standard_web_test.appiwt.timeout == 30 &&
      azurerm_application_insights_standard_web_test.appiwt.description == "" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].url == "https://example.invalid" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].http_verb == "GET" &&
      !azurerm_application_insights_standard_web_test.appiwt.request[0].parse_dependent_requests_enabled &&
      !azurerm_application_insights_standard_web_test.appiwt.request[0].follow_redirects_enabled &&
      length(azurerm_application_insights_standard_web_test.appiwt.request[0].header) == 0 &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].expected_status_code == 200 &&
      !azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].ssl_check_enabled &&
      length(azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].content) == 0 &&
      !contains([for key, _ in azurerm_application_insights_standard_web_test.appiwt.tags : startswith(key, "hidden-link:")], true)
    )
    error_message = "Previous defaults must be preserved and the provider must own the hidden-link tag."
  }
}

run "explicit_null_uses_module_defaults" {
  command = plan
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url              = "https://example.invalid"
      geo_locations            = ["emea-nl-ams-azr"]
      enabled                  = null
      retry_enabled            = null
      frequency                = null
      timeout                  = null
      http_verb                = null
      parse_dependent_requests = null
      follow_redirects         = null
    }
  }
  assert {
    condition = (
      azurerm_application_insights_standard_web_test.appiwt.enabled &&
      azurerm_application_insights_standard_web_test.appiwt.retry_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.frequency == 300 &&
      azurerm_application_insights_standard_web_test.appiwt.timeout == 30 &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].http_verb == "GET" &&
      !azurerm_application_insights_standard_web_test.appiwt.request[0].parse_dependent_requests_enabled &&
      !azurerm_application_insights_standard_web_test.appiwt.request[0].follow_redirects_enabled
    )
    error_message = "Explicit nulls must resolve to the module defaults."
  }
}

run "passes_request_validation_and_timeouts" {
  command = plan
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url               = "https://example.invalid/status"
      geo_locations             = ["emea-nl-ams-azr", "emea-gb-db3-azr"]
      http_verb                 = "POST"
      request_body              = "e30="
      request_headers           = [{ key = "Content-Type", value = "application/json" }, { key = "X-Contract", value = "1" }]
      follow_redirects          = false
      parse_dependent_requests  = true
      frequency                 = 600
      timeout                   = 60
      enabled                   = false
      retry_enabled             = false
      description               = "Contract"
      expected_http_status_code = 201
      ignore_http_status_code   = false
      content_validation = {
        ContentMatch    = "healthy"
        IgnoreCase      = true
        PassIfTextFound = true
      }
      ssl_check_enabled                 = true
      ssl_cert_remaining_lifetime_check = 30
      tags                              = { purpose = "contract" }
      timeouts                          = { create = "40m", read = "6m", update = "40m", delete = "40m" }
    }
  }
  assert {
    condition = (
      length(azurerm_application_insights_standard_web_test.appiwt.geo_locations) == 2 &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].body == "e30=" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].header[0].name == "Content-Type" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].header[0].value == "application/json" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].header[1].name == "X-Contract" &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].http_verb == "POST" &&
      !azurerm_application_insights_standard_web_test.appiwt.request[0].follow_redirects_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.request[0].parse_dependent_requests_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.description == "Contract" &&
      !azurerm_application_insights_standard_web_test.appiwt.enabled &&
      !azurerm_application_insights_standard_web_test.appiwt.retry_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.frequency == 600 &&
      azurerm_application_insights_standard_web_test.appiwt.timeout == 60 &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].content[0].content_match == "healthy" &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].content[0].ignore_case &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].content[0].pass_if_text_found &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].ssl_check_enabled &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].ssl_cert_remaining_lifetime == 30 &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].ignore_status_code == false &&
      azurerm_application_insights_standard_web_test.appiwt.validation_rules[0].expected_status_code == 201 &&
      azurerm_application_insights_standard_web_test.appiwt.tags["purpose"] == "contract" &&
      azurerm_application_insights_standard_web_test.appiwt.timeouts.create == "40m" &&
      azurerm_application_insights_standard_web_test.appiwt.timeouts.read == "6m" &&
      azurerm_application_insights_standard_web_test.appiwt.timeouts.update == "40m" &&
      azurerm_application_insights_standard_web_test.appiwt.timeouts.delete == "40m"
    )
    error_message = "Request, validation, tag and timeout options must reach the resource."
  }
}

run "derives_resource_group_name_from_deprecated_id" {
  command = plan
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    resource_group_name = null
    resource_group_id   = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/legacy-rg"
    settings = {
      request_url   = "https://example.invalid"
      geo_locations = ["emea-nl-ams-azr"]
    }
  }
  assert {
    condition     = azurerm_application_insights_standard_web_test.appiwt.resource_group_name == "legacy-rg"
    error_message = "The deprecated resource_group_id input must keep resolving the resource group name."
  }
}

run "warns_that_raw_configuration_is_ignored" {
  command         = plan
  expect_failures = [check.standard_web_test_configuration_ignored]
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url   = "https://example.invalid"
      geo_locations = ["emea-nl-ams-azr"]
      configuration = { web_test = "<WebTest />" }
    }
  }
}

run "rejects_invalid_frequency" {
  command         = plan
  expect_failures = [var.settings]
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url   = "https://example.invalid"
      geo_locations = ["emea-nl-ams-azr"]
      frequency     = 42
    }
  }
}

run "rejects_lifetime_without_ssl_check" {
  command         = plan
  expect_failures = [var.settings]
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url                       = "https://example.invalid"
      geo_locations                     = ["emea-nl-ams-azr"]
      ssl_cert_remaining_lifetime_check = 30
    }
  }
}

run "rejects_lifetime_above_provider_limit" {
  command         = plan
  expect_failures = [var.settings]
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url                       = "https://example.invalid"
      geo_locations                     = ["emea-nl-ams-azr"]
      ssl_check_enabled                 = true
      ssl_cert_remaining_lifetime_check = 366
    }
  }
}

run "rejects_unsupported_http_verb" {
  command         = plan
  expect_failures = [var.settings]
  module {
    source = "../modules/app_insights/standard_web_test"
  }
  variables {
    settings = {
      request_url   = "https://example.invalid"
      geo_locations = ["emea-nl-ams-azr"]
      http_verb     = "TRACE"
    }
  }
}
