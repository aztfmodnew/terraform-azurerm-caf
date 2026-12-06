# Application Insights Analytics Item Module

Deploys an `azurerm_application_insights_analytics_item` (a saved query, function, folder or recent item) in an Application Insights component.

## Usage

```hcl
module "analytics_item" {
  source = "./modules/app_insights/analytics_item"

  global_settings = var.global_settings
  client_config   = var.client_config
  settings        = var.analytics_item_settings

  remote_objects = {
    application_insights = var.application_insights
  }
}
```

### Settings

| Attribute | Required | Description |
| --- | --- | --- |
| `name` | Yes | Item name. Processed by azurecaf (`azurerm_application_insights_analytics_item`) unless `name_override` is set. |
| `name_override` | No | Exact name, passed through azurecaf unchanged. |
| `type` | Yes | `query`, `function`, `folder` or `recent`. |
| `scope` | Yes | `shared` or `user`. Must be `shared` when `type = "function"`. |
| `content` | Yes | Query or function body. |
| `function_alias` | No | Required when `type = "function"`. |
| `application_insights_id` / `application_insights = { key, lz_key }` / `application_insights_key` | One of | Parent component. Resolved in that order of precedence; a missing parent fails the plan with a clear precondition message. |
| `timeouts` | No | `create`, `read`, `update`, `delete` duration strings. |

```hcl
settings = {
  name                 = "failed-requests"
  application_insights = { key = "appi1" }
  type                 = "query"
  scope                = "shared"
  content              = "requests | where success == false"
}
```

### Outputs

`id`, `time_created`, `time_modified`, `version`.

## Examples and tests

- Example: `examples/app_insights/104-analytics-and-keys`.
- Contract tests (plan only, mocked `azurerm` and `azurecaf`), from the repository root:

```bash
terraform -chdir=./examples init -backend=false -test-directory=tests/unit/app_insights/analytics_item
terraform -chdir=./examples test -test-directory=tests/unit/app_insights/analytics_item
```

- Shared runner:

```bash
terraform -chdir=./examples test -test-directory=./tests/mock \
  -var-file=./app_insights/104-analytics-and-keys/configuration.tfvars
```

The tests check parent resolution through all three forms, the missing-parent precondition, every validation, setting passthrough, naming inputs and timeouts. Because the mocked `azurecaf` result is unknown at plan, the generated name is not asserted; service-side behavior (for example Azure rejecting a function alias) is not verified.
