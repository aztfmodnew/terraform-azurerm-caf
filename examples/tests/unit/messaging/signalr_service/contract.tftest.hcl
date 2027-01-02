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
    condition     = azurerm_signalr_service.signalr_service.live_trace[0].enabled == true && azurerm_signalr_service.signalr_service.live_trace[0].connectivity_logs_enabled == true && azurerm_signalr_service.signalr_service.live_trace[0].http_request_logs_enabled == false && azurerm_signalr_service.signalr_service.live_trace[0].messaging_logs_enabled == true
    error_message = "Expected all four live_trace flags to be wired on azurerm_signalr_service."
  }
}

run "signalr_live_trace_precedence_over_legacy" {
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
      name                = "sigr-precedence"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      live_trace_enabled  = false
      live_trace = {
        enabled                   = true
        connectivity_logs_enabled = false
        http_request_logs_enabled = true
        messaging_logs_enabled    = false
      }
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
    }
  }

  assert {
    condition     = azurerm_signalr_service.signalr_service.live_trace[0].enabled == true && azurerm_signalr_service.signalr_service.live_trace[0].connectivity_logs_enabled == false && azurerm_signalr_service.signalr_service.live_trace[0].http_request_logs_enabled == true && azurerm_signalr_service.signalr_service.live_trace[0].messaging_logs_enabled == false
    error_message = "Expected modern live_trace block to take precedence over conflicting legacy live_trace_enabled."
  }
}

run "signalr_live_trace_enabled_legacy_false" {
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
      name                = "sigr-legacy-false"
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

run "signalr_live_trace_enabled_legacy_true" {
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
      name                = "sigr-legacy-true"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      live_trace_enabled  = true
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
    }
  }

  assert {
    condition     = azurerm_signalr_service.signalr_service.live_trace[0].enabled == true
    error_message = "Expected legacy live_trace_enabled = true to map cleanly into live_trace[0].enabled."
  }
}

run "signalr_live_trace_omitted" {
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
      name                = "sigr-default"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
    }
  }

  assert {
    condition     = length(azurerm_signalr_service.signalr_service.live_trace) == 1 && azurerm_signalr_service.signalr_service.live_trace[0].enabled == false
    error_message = "Expected an explicitly disabled live_trace block when both live_trace and live_trace_enabled are omitted."
  }
}

run "signalr_live_trace_explicit_null" {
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
      name                = "sigr-null"
      location            = "westeurope"
      resource_group_name = "rg-msg"
      live_trace          = null
      live_trace_enabled  = null
      sku = {
        name     = "Standard_S1"
        capacity = 1
      }
    }
  }

  assert {
    condition     = length(azurerm_signalr_service.signalr_service.live_trace) == 1 && azurerm_signalr_service.signalr_service.live_trace[0].enabled == false
    error_message = "Expected an explicitly disabled live_trace block when both live_trace and live_trace_enabled are explicitly null."
  }
}
