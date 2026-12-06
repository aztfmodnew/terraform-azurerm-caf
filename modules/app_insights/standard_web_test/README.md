# Standard availability tests

Deploys `azurerm_application_insights_standard_web_test`. The module previously
used an AzAPI `Microsoft.Insights/webtests` resource; it now uses the native
resource with the same `settings` shape.

Required settings are `request_url` and `geo_locations`. Optional settings are
`description`, `enabled`, `frequency`, `timeout`, `retry_enabled`,
`request_headers`, `http_verb`, `request_body`, `follow_redirects`,
`parse_dependent_requests`, `expected_http_status_code`, `ignore_http_status_code`,
`content_validation`, `ssl_check_enabled`, `ssl_cert_remaining_lifetime_check`,
`tags` and `timeouts`. See the `settings` variable description for details.

Existing module defaults are kept by passing them explicitly, because the native
resource defaults differ for some of them: `enabled = true`,
`retry_enabled = true`, `follow_redirects = false`,
`parse_dependent_requests = false`, `frequency = 300`, `timeout = 30`,
`expected_http_status_code = 200` and `ssl_check_enabled = false`.

Input changes compared with the AzAPI implementation:

| Input | Behavior |
| --- | --- |
| `request_headers` | Still `key`/`value` entries; they map to the native `header` blocks (`name`/`value`). |
| `request_body` | The provider base64 encodes it when it is not already base64 encoded, so existing base64 values keep working. |
| `content_validation` | Keeps the PascalCase attributes `ContentMatch`, `IgnoreCase` and `PassIfTextFound`. |
| `configuration.web_test` | Deprecated and ignored (the native resource has no raw WebTest document). A check warning is reported when it is set. |
| `resource_group_id` | Deprecated; use `resource_group_name`. The name is derived from the id when only the id is supplied. The root passes `resource_group_name`. |
| `ssl_cert_remaining_lifetime_check` | Must now be between 1 and 365, as enforced by the provider. |
| `http_verb` | Must be `GET`, `POST`, `PUT`, `PATCH`, `DELETE`, `HEAD` or `OPTIONS`. |

The provider adds and removes the `hidden-link` tag that links the test to its
Application Insights component, so the module does not set it. The `id` output
is the native resource id (the `webTests` segment is already camelCase, as
expected by metric alerts); `synthetic_monitor_id` is also exported.

The CAF name is generated with an `azurecaf_name` resource that keeps the classic
web test resource type, so the slug of the names created by the AzAPI
implementation is unchanged. The previous implementation read the name through
an `azurecaf_name` data source, which generated a new random suffix on every plan
when `random_length` was greater than zero and therefore replaced the test on
each apply; the resource keeps the generated name stable in state.

## Migrating existing state

The resource address changes from `azapi_resource.appiwt` to
`azurerm_application_insights_standard_web_test.appiwt` and the CAF name changes
from a data source to a resource. Terraform `moved` blocks cannot convert an
AzAPI resource into an AzureRM resource (the cross-type move fails with
"Move Resource State Not Supported"), so no `moved` block is provided.

Availability tests are stateless monitors, so the simplest path is to run
`terraform apply`: Terraform destroys the AzAPI test and creates the native one
(with a newly generated name, as the name resource is new). The test history of
the old resource is lost.

Importing the existing test into the native resource does not avoid that
replacement: the new `azurecaf_name.appiwt` resource makes the generated name
unknown during the plan (verified with an imported test and an imported name
resource), so the name forces one replacement. Because the monitor holds no data
that cannot be recreated, applying directly is the recommended path. If you want
the old test removed from state without deleting it in Azure first, run
`terraform state rm "$ADDR.azapi_resource.appiwt"` before applying and delete the
orphaned test in Azure afterwards.

## Tests

Focused, plan-only contracts assert defaults, request and validation mapping,
timeouts, the deprecated inputs and the validation failures:

```shell
terraform -chdir=examples init -backend=false -input=false -test-directory=tests/unit/app_insights/standard_web_test
terraform -chdir=examples test -test-directory=tests/unit/app_insights/standard_web_test -no-color
```

From the repository root, test the existing example with the shared runner:

```shell
terraform -chdir=examples test -test-directory=tests/mock -var-file=app_insights/103-web-test/configuration.tfvars
```

Initialize examples first. This checks mock plan generation, not execution of
the availability test in Azure. See the [test guide](../../../examples/tests/README.md).
