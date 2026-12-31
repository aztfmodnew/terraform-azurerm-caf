mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  global_settings = {
    prefixes      = ["caf"]
    random_length = 3
    passthrough   = false
    use_slug      = true
    tags = {
      environment = "test"
    }
  }
  client_config = {
    landingzone_key = "local"
  }
  location            = "westeurope"
  resource_group_name = "rg-search-test"
  resource_group = {
    name     = "rg-search-test"
    location = "westeurope"
    tags = {
      owner = "platform"
    }
  }
  base_tags = true
  managed_identities = {
    local = {
      search_uami = {
        id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-search-test/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-search"
      }
    }
  }
}

run "modern_ai_search_with_semantic_tags_bypass_and_uami" {
  command = plan

  module {
    source = "../modules/search_service"
  }

  variables {
    identity = {
      type                  = "SystemAssigned, UserAssigned"
      managed_identity_keys = ["search_uami"]
    }
    settings = {
      name                          = "ai-search"
      sku                           = "standard"
      local_authentication_enabled  = false
      public_network_access_enabled = false
      network_rule_bypass_option    = "AzureServices"
      semantic_search_sku           = "standard"
      partition_count               = 1
      replica_count                 = 2
      tags = {
        workload = "ai"
      }
    }
  }

  assert {
    condition     = azurerm_search_service.search_service.semantic_search_sku == "standard"
    error_message = "Expected semantic_search_sku to be standard on non-free SKU."
  }

  assert {
    condition     = azurerm_search_service.search_service.network_rule_bypass_option == "AzureServices"
    error_message = "Expected network_rule_bypass_option to be AzureServices."
  }

  assert {
    condition     = azurerm_search_service.search_service.tags["workload"] == "ai" && azurerm_search_service.search_service.tags["environment"] == "test"
    error_message = "Expected merged tags from global_settings and settings."
  }

  assert {
    condition     = length(azurerm_search_service.search_service.identity[0].identity_ids) == 1
    error_message = "Expected resolved UserAssigned managed identity ID."
  }
}

run "free_sku_omits_semantic_and_scaling_arguments" {
  command = plan

  module {
    source = "../modules/search_service"
  }

  variables {
    settings = {
      name                = "ai-search-free"
      sku                 = "free"
      semantic_search_sku = "standard"
      partition_count     = 2
      replica_count       = 2
    }
  }

  assert {
    condition     = azurerm_search_service.search_service.semantic_search_sku == null
    error_message = "semantic_search_sku must be null when sku is free."
  }

  assert {
    condition     = azurerm_search_service.search_service.partition_count == null && azurerm_search_service.search_service.replica_count == null
    error_message = "partition_count and replica_count must be null when sku is free."
  }
}
