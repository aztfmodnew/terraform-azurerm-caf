global_settings = {
  default_region = "region1"
  regions = {
    region1 = "australiaeast"
  }
  random_length = 5
}

resource_groups = {
  rg1 = {
    name = "appinsights-analytics"
  }
}

log_analytics = {
  law1 = {
    name               = "appinsights-analytics"
    resource_group_key = "rg1"
  }
}

azurerm_application_insights = {
  appi1 = {
    name               = "appinsights-analytics"
    resource_group_key = "rg1"
    application_type   = "web"
    log_analytics_workspace = {
      key = "law1"
    }
  }
}

azurerm_application_insights_analytics_item = {
  shared_query = {
    name = "failed-requests"
    application_insights = {
      key = "appi1"
    }
    type    = "query"
    scope   = "shared"
    content = "requests | where success == false | summarize count() by name"
  }
  shared_function = {
    name = "failed-requests-function"
    application_insights = {
      key = "appi1"
    }
    type           = "function"
    scope          = "shared"
    function_alias = "FailedRequests"
    content        = "requests | where success == false"
  }
}

azurerm_application_insights_api_key = {
  read_telemetry = {
    name = "read-telemetry"
    application_insights = {
      key = "appi1"
    }
    read_permissions = ["aggregate", "api", "draft", "extendqueries", "search"]
  }
  annotations = {
    name = "write-annotations"
    application_insights = {
      key = "appi1"
    }
    write_permissions = ["annotations"]
  }
}

azurerm_application_insights_smart_detection_rule = {
  slow_page_load = {
    name = "Slow page load time"
    application_insights = {
      key = "appi1"
    }
    enabled                            = true
    send_emails_to_subscription_owners = false
    additional_email_recipients        = ["alerts@example.com"]
  }
}
