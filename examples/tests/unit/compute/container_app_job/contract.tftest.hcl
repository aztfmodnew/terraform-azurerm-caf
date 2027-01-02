mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "caj-nightly-01"
    }
  }
}

run "container_app_job_scheduled_plan" {
  command = plan

  module {
    source = "../modules/compute/container_app_job"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    resource_group = {
      name     = "rg-apps"
      location = "westeurope"
    }
    remote_objects = {
      container_app_environments = {
        local = {
          cae1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-apps/providers/Microsoft.App/managedEnvironments/cae1" }
        }
      }
      managed_identities = {
        local = {
          mi1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-apps/providers/Microsoft.ManagedIdentity/userAssignedIdentities/mi1" }
        }
      }
    }
    settings = {
      name                          = "nightly"
      container_app_environment_key = "cae1"
      replica_timeout_in_seconds    = 300
      replica_retry_limit           = 2
      schedule_trigger_config = {
        cron_expression          = "0 2 * * *"
        parallelism              = 1
        replica_completion_count = 1
      }
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["mi1"]
      }
      template = {
        container = [
          {
            name   = "batch"
            image  = "mcr.microsoft.com/k8se/quickstart-jobs:latest"
            cpu    = 0.5
            memory = "1Gi"
          }
        ]
      }
    }
  }

  assert {
    condition     = azurecaf_name.caj.resource_type == "azurerm_container_app_job" && azurerm_container_app_job.job.replica_timeout_in_seconds == 300
    error_message = "Expected scheduled Container App Job azurecaf_name resource_type and timeout."
  }

  assert {
    condition     = azurerm_container_app_job.job.schedule_trigger_config[0].cron_expression == "0 2 * * *" && azurerm_container_app_job.job.identity[0].type == "UserAssigned"
    error_message = "Expected cron schedule and UserAssigned identity resolved via managed_identities.tf."
  }
}

run "container_app_job_multiple_triggers_rejected" {
  command = plan

  module {
    source = "../modules/compute/container_app_job"
  }

  variables {
    global_settings = {
      prefixes      = []
      random_length = 0
      passthrough   = true
      use_slug      = false
    }
    resource_group = {
      name     = "rg-apps"
      location = "westeurope"
    }
    settings = {
      name                         = "bad"
      container_app_environment_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-apps/providers/Microsoft.App/managedEnvironments/cae1"
      replica_timeout_in_seconds   = 60
      manual_trigger_config        = { parallelism = 1 }
      schedule_trigger_config      = { cron_expression = "0 * * * *" }
      template = {
        container = [
          {
            name   = "c1"
            image  = "alpine:latest"
            cpu    = 0.25
            memory = "0.5Gi"
          }
        ]
      }
    }
  }

  expect_failures = [var.settings]
}
