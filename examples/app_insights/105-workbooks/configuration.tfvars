global_settings = {
  default_region = "region1"
  regions = {
    region1 = "australiaeast"
  }
  random_length = 5
}

resource_groups = {
  rg1 = {
    name = "appinsights-workbooks"
  }
}

azurerm_application_insights_workbook = {
  wb1 = {
    # The provider requires the workbook name to be a lowercase GUID, so CAF naming is not applied.
    name               = "5b4a1f30-6d0e-4f0a-9d8c-3a7e2b1c9f10"
    resource_group_key = "rg1"
    display_name       = "Example workbook"
    description        = "Minimal workbook created by the CAF module"
    data_json          = <<-JSON
      {
        "version": "Notebook/1.0",
        "items": [
          {
            "type": 1,
            "content": {
              "json": "Hello from Terraform"
            },
            "name": "text - 0"
          }
        ],
        "isLocked": false,
        "fallbackResourceIds": []
      }
    JSON
    tags = {
      purpose = "example"
    }
  }
}

azurerm_application_insights_workbook_template = {
  wbt1 = {
    name               = "example-workbook-template"
    resource_group_key = "rg1"
    author             = "caf"
    priority           = 1
    template_data      = <<-JSON
      {
        "version": "Notebook/1.0",
        "items": [
          {
            "type": 1,
            "content": {
              "json": "Hello from a template"
            },
            "name": "text - 0"
          }
        ]
      }
    JSON
    galleries = [
      {
        name          = "Example gallery"
        category      = "Examples"
        order         = 100
        resource_type = "microsoft.insights/components"
        type          = "workbook"
      }
    ]
    tags = {
      purpose = "example"
    }
  }
}
