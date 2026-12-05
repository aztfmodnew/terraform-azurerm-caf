mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = { result = "caf-gateway-project" }
  }
}

variables {
  global_settings = {
    default_region = "region1"
    regions = {
      region1 = "westeurope"
      region2 = "eastus"
    }
    prefixes      = ["test"]
    suffixes      = ["caf"]
    random_length = 0
    random_seed   = 1
    passthrough   = false
    use_slug      = true
  }
  client_config = {
    landingzone_key = "local"
  }
  cognitive_account_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/foundry/providers/Microsoft.CognitiveServices/accounts/foundry"
  remote_objects = {
    managed_identities = {
      local = {
        project = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/foundry/providers/Microsoft.ManagedIdentity/userAssignedIdentities/project"
        }
      }
    }
  }
}

run "complete_project_contract" {
  command = apply

  module {
    source = "../modules/cognitive_services/cognitive_account_project"
  }

  variables {
    base_tags = true
    settings = {
      name         = "gateway-project"
      region       = "region2"
      description  = "AI Gateway Foundry project"
      display_name = "AI Gateway Foundry"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["project"]
      }
      tags = {
        environment = "test"
      }
      timeouts = {
        create = "45m"
        read   = "10m"
        update = "35m"
        delete = "25m"
      }
    }
  }

  assert {
    condition = (
      azurerm_cognitive_account_project.project.name == "caf-gateway-project" &&
      azurerm_cognitive_account_project.project.location == "eastus" &&
      azurerm_cognitive_account_project.project.identity[0].type == "UserAssigned" &&
      azurerm_cognitive_account_project.project.identity[0].identity_ids == toset([var.remote_objects.managed_identities.local.project.id]) &&
      azurerm_cognitive_account_project.project.description == "AI Gateway Foundry project" &&
      azurerm_cognitive_account_project.project.display_name == "AI Gateway Foundry" &&
      azurerm_cognitive_account_project.project.timeouts.create == "45m" &&
      azurerm_cognitive_account_project.project.timeouts.read == "10m" &&
      azurerm_cognitive_account_project.project.timeouts.update == "35m" &&
      azurerm_cognitive_account_project.project.timeouts.delete == "25m"
    )
    error_message = "The project must preserve the complete identity, metadata, output, and timeout contract."
  }

  assert {
    condition = (
      azurecaf_name.project.name == "gateway-project" &&
      azurecaf_name.project.resource_type == "azurerm_cognitive_account_ai_foundry_project" &&
      azurecaf_name.project.prefixes == tolist(["test"]) &&
      azurecaf_name.project.suffixes == tolist(["caf"]) &&
      azurecaf_name.project.random_length == 0 &&
      azurecaf_name.project.random_seed == 1 &&
      !azurecaf_name.project.passthrough &&
      azurecaf_name.project.use_slug
    )
    error_message = "The project must preserve the CAF naming contract."
  }

  assert {
    condition = (
      output.default == azurerm_cognitive_account_project.project.default &&
      output.endpoints == azurerm_cognitive_account_project.project.endpoints &&
      output.principal_id == azurerm_cognitive_account_project.project.identity[0].principal_id &&
      output.tenant_id == azurerm_cognitive_account_project.project.identity[0].tenant_id &&
      output.rbac_id == azurerm_cognitive_account_project.project.identity[0].principal_id
    )
    error_message = "Project computed endpoint, default, and identity values must be exposed by the module outputs."
  }
}

run "defaults_to_system_identity" {
  command = plan

  module {
    source = "../modules/cognitive_services/cognitive_account_project"
  }

  variables {
    settings = {
      name = "system-project"
    }
  }

  assert {
    condition     = azurerm_cognitive_account_project.project.identity[0].type == "SystemAssigned"
    error_message = "Project identity must default to SystemAssigned."
  }
}

run "falls_back_to_default_region_and_provider_timeouts" {
  command = plan

  module {
    source = "../modules/cognitive_services/cognitive_account_project"
  }

  variables {
    settings = {
      name     = "default-region"
      timeouts = {}
    }
  }

  assert {
    condition = (
      azurerm_cognitive_account_project.project.location == "westeurope" &&
      azurerm_cognitive_account_project.project.timeouts.create == "30m" &&
      azurerm_cognitive_account_project.project.timeouts.read == "5m" &&
      azurerm_cognitive_account_project.project.timeouts.update == "30m" &&
      azurerm_cognitive_account_project.project.timeouts.delete == "30m"
    )
    error_message = "Omitted region and timeouts must use the global default region and provider default durations."
  }
}

run "rejects_invalid_identity_type" {
  command = plan

  module {
    source = "../modules/cognitive_services/cognitive_account_project"
  }

  variables {
    settings = {
      name     = "bad"
      identity = { type = "None" }
    }
  }

  expect_failures = [var.settings]
}

run "rejects_user_assigned_without_identities" {
  command = plan

  module {
    source = "../modules/cognitive_services/cognitive_account_project"
  }

  variables {
    settings = {
      name     = "bad"
      identity = { type = "UserAssigned" }
    }
  }

  expect_failures = [var.settings]
}
