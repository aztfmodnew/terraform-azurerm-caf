mock_provider "azurerm" {}
mock_provider "azuread" {}
mock_provider "azapi" {}
mock_provider "azurecaf" {}
mock_provider "external" {}

run "api_policy_with_xml_content_and_timeouts" {
  command = plan

  module {
    source = "../modules/apim/api_management_api_policy"
  }

  variables {
    global_settings     = {}
    client_config       = { landingzone_key = "local" }
    remote_objects      = {}
    api_name            = "example-api"
    api_management_name = "example-apim"
    resource_group_name = "example-rg"
    settings = {
      api = { key = "example-api" }
      api_management = {
        key = "example-apim"
      }
      resource_group = { key = "example-rg" }
      xml_content    = "<policies><inbound /></policies>"
      timeouts = {
        create = "40m"
        read   = "6m"
        update = "40m"
        delete = "40m"
      }
    }
  }

  assert {
    condition     = azurerm_api_management_api_policy.apim.xml_content == "<policies><inbound /></policies>"
    error_message = "The API policy XML content must be passed to the provider."
  }
  assert {
    condition     = azurerm_api_management_api_policy.apim.timeouts.update == "40m"
    error_message = "The API policy timeouts must be passed to the provider."
  }
}

run "api_policy_with_xml_link" {
  command = plan

  module {
    source = "../modules/apim/api_management_api_policy"
  }
  variables {
    global_settings     = {}
    client_config       = { landingzone_key = "local" }
    remote_objects      = {}
    api_name            = "example-api"
    api_management_name = "example-apim"
    resource_group_name = "example-rg"
    settings = {
      api            = { key = "example-api" }
      xml_link       = "https://example.com/policy.xml"
      timeouts       = {}
      api_management = { key = "example-apim" }
      resource_group = { key = "example-rg" }
    }
  }

  assert {
    condition     = azurerm_api_management_api_policy.apim.xml_link == "https://example.com/policy.xml"
    error_message = "The API policy XML link must be passed to the provider."
  }
}

run "generated_names_are_used_in_policy" {
  command = plan

  module {
    source = "../"
  }

  variables {
    client_config = {
      landingzone_key         = "local"
      subscription_id         = "00000000-0000-0000-0000-000000000000"
      tenant_id               = "00000000-0000-0000-0000-000000000000"
      logged_user_objectId    = "00000000-0000-0000-0000-000000000000"
      logged_aad_app_objectId = "00000000-0000-0000-0000-000000000000"
    }
    global_settings = {
      default_region = "region1"
      regions        = { region1 = "westeurope" }
      random_length  = 4
      passthrough    = false
    }
    apim = {
      api_management_policy_fragment = {
        access = {
          name              = "ai-access"
          api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ApiManagement/service/apim"
          value             = "<fragment />"
        }
      }
      api_management_backend_pool = {
        chat = {
          name              = "ai-chat-pool"
          api_version       = "2025-09-01-preview"
          api_management_id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg/providers/Microsoft.ApiManagement/service/apim"
          services          = [{ name = "child" }]
        }
      }
      api_management_api_policy = {
        chat = {
          api            = { name = "api" }
          api_management = { name = "apim" }
          resource_group = { name = "rg" }
          caf_policy_references = {
            policy_fragment_key = "access"
            backend_pool_key    = "chat"
          }
        }
        fragment_only = {
          api                   = { name = "api" }
          api_management        = { name = "apim" }
          resource_group        = { name = "rg" }
          caf_policy_references = { policy_fragment_key = "access" }
          xml_content           = null
          xml_link              = null
        }
        pool_only = {
          api                   = { name = "api" }
          api_management        = { name = "apim" }
          resource_group        = { name = "rg" }
          caf_policy_references = { backend_pool_key = "chat" }
        }
        literal = {
          api            = { name = "api" }
          api_management = { name = "apim" }
          resource_group = { name = "rg" }
          xml_content    = "<policies><!-- caller XML --><inbound /></policies>"
          caf_policy_references = {
            policy_fragment_key = "unused-missing-key"
            backend_pool_key    = "unused-missing-key"
          }
        }
        link = {
          api                   = { name = "api" }
          api_management        = { name = "apim" }
          resource_group        = { name = "rg" }
          caf_policy_references = { backend_pool_key = "unused-missing-key" }
          xml_link              = "https://example.com/policy.xml"
        }
        null_references = {
          api                   = { name = "api" }
          api_management        = { name = "apim" }
          resource_group        = { name = "rg" }
          caf_policy_references = null
          xml_content           = "<policies><inbound /></policies>"
        }
      }
    }
  }

  override_resource {
    target          = module.api_management_policy_fragment["access"].azurecaf_name.resource
    override_during = plan
    values          = { result = "fragment-ai-access-a1b2" }
  }
  override_resource {
    target          = module.api_management_backend_pool["chat"].azurecaf_name.resource
    override_during = plan
    values          = { result = "backend-ai-chat-pool-c3d4" }
  }

  assert {
    condition = (
      module.api_management_policy_fragment["access"].name == "fragment-ai-access-a1b2" &&
      module.api_management_backend_pool["chat"].name == "backend-ai-chat-pool-c3d4" &&
      module.api_management_api_policy["chat"].xml_content == join("\n", [
        "<policies>",
        "  <inbound>",
        "    <base />",
        "    <include-fragment fragment-id=\"${module.api_management_policy_fragment["access"].name}\" />",
        "    <set-backend-service backend-id=\"${module.api_management_backend_pool["chat"].name}\" />",
        "  </inbound>",
        "  <backend><forward-request timeout=\"120\" /></backend>",
        "  <outbound><base /></outbound>",
        "  <on-error><base /></on-error>",
        "</policies>",
      ]) &&
      length(regexall("__[A-Z_]+__", module.api_management_api_policy["chat"].xml_content)) == 0
    )
    error_message = "The policy must contain the actual non-passthrough CAF fragment and backend pool names."
  }
  assert {
    condition = (
      strcontains(module.api_management_api_policy["fragment_only"].xml_content, "fragment-id=\"${module.api_management_policy_fragment["access"].name}\"") &&
      !strcontains(module.api_management_api_policy["fragment_only"].xml_content, "set-backend-service") &&
      strcontains(module.api_management_api_policy["pool_only"].xml_content, "backend-id=\"${module.api_management_backend_pool["chat"].name}\"") &&
      !strcontains(module.api_management_api_policy["pool_only"].xml_content, "include-fragment")
    )
    error_message = "Each selector must compose only its own standard policy element from the resource-backed name."
  }
  assert {
    condition = (
      module.api_management_api_policy["literal"].xml_content == "<policies><!-- caller XML --><inbound /></policies>" &&
      module.api_management_api_policy["link"].xml_link == "https://example.com/policy.xml" &&
      module.api_management_api_policy["null_references"].xml_content == "<policies><inbound /></policies>" &&
      length(module.api_management_internal_gateway_dns) == 0
    )
    error_message = "Explicit literal/linked policies take precedence without resolving selectors, null references preserve XML, and no DNS opt-in creates no shared DNS modules."
  }
}
