mock_provider "azurerm" {}

mock_provider "azurecaf" {
  mock_resource "azurecaf_name" {
    defaults = {
      result = "crcr-dockerhub-01"
    }
  }
}

run "acr_cache_rule_with_credential_set_plan" {
  command = plan

  module {
    source = "../modules/compute/container_registry_cache_rule"
  }

  variables {
    global_settings = {
      prefixes      = ["caf"]
      random_length = 0
      passthrough   = false
      use_slug      = true
    }
    client_config = { landingzone_key = "local" }
    remote_objects = {
      azure_container_registries = {
        local = {
          acr1 = { id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-acr/providers/Microsoft.ContainerRegistry/registries/acr1" }
        }
      }
    }
    settings = {
      name                   = "dockerhub"
      container_registry_key = "acr1"
      source_repo            = "docker.io/library/*"
      target_repo            = "cache/dockerhub/*"
      credential_set = {
        name         = "dockerhub"
        login_server = "docker.io"
        identity = {
          type = "SystemAssigned"
        }
        authentication_credentials = {
          username_secret_id = "https://kv1.vault.azure.net/secrets/docker-user"
          password_secret_id = "https://kv1.vault.azure.net/secrets/docker-pass"
        }
      }
    }
  }

  assert {
    condition     = azurecaf_name.cache_rule.resource_type == "azurerm_container_registry_cache_rule" && length(azurerm_container_registry_credential_set.credential_set) == 1
    error_message = "Expected ACR cache rule and inline credential set."
  }
}
