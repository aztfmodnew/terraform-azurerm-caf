mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "mock-signalr"
    }
  }
}

run "signalr_live_trace_block" {
  command = plan

  module {
    source = "../modules/messaging/signalr_service"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config = { landingzone_key = "local" }
    settings = {
      name                = "sigr-modern"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
      live_trace = {
        enabled                   = true
        connectivity_logs_enabled = true
        http_request_logs_enabled = false
        messaging_logs_enabled    = true
      }
    }
  }

  assert {
    condition     = azurerm_signalr_service.signalr_service.live_trace[0].enabled == true && azurerm_signalr_service.signalr_service.live_trace[0].http_request_logs_enabled == false
    error_message = "Expected live_trace block to be wired on azurerm_signalr_service."
  }
}

run "signalr_live_trace_enabled_legacy_compat" {
  command = plan

  module {
    source = "../modules/messaging/signalr_service"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
      tags          = {}
    }
    client_config = { landingzone_key = "local" }
    settings = {
      name                = "sigr-legacy"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      live_trace_enabled  = false
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
    }
  }

  assert {
    condition     = azurerm_signalr_service.signalr_service.live_trace[0].enabled == false
    error_message = "Expected legacy live_trace_enabled = false to map cleanly into live_trace[0].enabled."
  }
}
