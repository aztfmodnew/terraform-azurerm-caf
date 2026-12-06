# Application Insights Workbook Template Module

Deploys an `azurerm_application_insights_workbook_template` using CAF naming.

## Usage

```hcl
module "workbook_template" {
  source = "./modules/app_insights/workbook_template"

  global_settings = var.global_settings
  client_config   = var.client_config
  resource_group  = var.resource_group
  settings        = var.workbook_template_settings
  base_tags       = true
}
```

`resource_group` must provide `name` and `location`, which `location` and `resource_group_name` can override. `base_tags` merges global and resource group tags with `settings.tags`.

### Settings

| Attribute | Required | Description |
| --- | --- | --- |
| `name` | Yes | 1-80 characters. Processed by azurecaf (`azurerm_application_insights_workbook_template`) unless `name_override` is set. |
| `name_override` | No | Exact name (1-80 characters), passed through azurecaf unchanged. |
| `template_data` | Yes | Valid JSON string with the template definition. |
| `galleries` | Yes | At least one `{ name, category, order, resource_type, type }`; `name` and `category` are required, the rest use provider defaults when omitted. |
| `author` | No | Template author. |
| `localized` | No | Localized template data as a string. |
| `priority` | No | Provider default `0`. |
| `tags` | No | Merged over the base tags. |
| `timeouts` | No | `create`, `read`, `update`, `delete`. |

```hcl
settings = {
  name               = "example-workbook-template"
  resource_group_key = "rg1"
  template_data      = <<-JSON
    { "version": "Notebook/1.0", "items": [] }
  JSON
  galleries = [{ name = "Example gallery", category = "Examples" }]
}
```

### Outputs

`id`.

## Examples and tests

- Example: `examples/app_insights/105-workbooks`.
- Contract tests (plan only, mocked providers), from the repository root:

```bash
terraform -chdir=./examples init -backend=false -test-directory=tests/unit/app_insights/workbook_template
terraform -chdir=./examples test -test-directory=tests/unit/app_insights/workbook_template
```

- Shared runner:

```bash
terraform -chdir=./examples test -test-directory=./tests/mock \
  -var-file=./app_insights/105-workbooks/configuration.tfvars
```

The tests check passthrough of every setting and gallery attribute, omitted/null/zero optional values, naming inputs and `name_override`, the 80-character boundary, location and tag resolution, timeouts and each validation. The generated name and service-side template validation are not verified.
