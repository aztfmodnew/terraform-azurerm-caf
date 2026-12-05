---
name: mock-testing
description: Execute and debug Terraform mock tests for Azure CAF modules. Use this skill when user asks to test a module, run tests, or debug test failures.
---

# Mock Testing for Azure CAF Modules

Mock tests validate that your Terraform module can successfully generate a plan without requiring actual Azure resources, the Azure CLI, an Azure login, an access token, or an Azure subscription.

## Terraform MCP Integration

When test failures indicate possible schema drift (missing/renamed attributes), confirm provider schema with:
- `mcp_terraform_get_provider_details`

When comparing expected module interfaces, use:
- `mcp_terraform_search_modules`
- `mcp_terraform_get_module_details`

## Why Mock Testing is MANDATORY

Mock tests ensure:
- ✅ All variable references are correct
- ✅ Resource syntax is valid
- ✅ Dependencies are properly resolved
- ✅ No circular dependencies exist
- ✅ Examples work correctly
- ✅ No breaking changes introduced

## Directory Structure: Examples and Mock Tests

Reuse `tests/mock` and the existing shared mock-data directory for example
planning; do not create a parallel suite merely to repeat the same plans.
Module-specific tests are justified by explicit behavioral assertions or
expected failures that the shared runner does not cover. Store them under
`examples/tests/unit/<category>/<module>/contract.tftest.hcl`, preserving child
paths where needed. Additional focused files may use descriptive names.
Follow the [test contract](../../../examples/tests/README.md#contract-for-new-and-updated-tests).
Select the directory containing the suite explicitly; Terraform does not
recursively discover nested suites from `tests/unit`. Local module source paths
remain relative to the examples configuration directory.
Document purpose and the opt-in execution command in the module README.
Do not modify the existing mock runner, shared defaults, general test or
pipelines as part of contract organization.

Load all complementary example variable files in a documented deterministic
order, but do not combine alternative complete configurations. Providers not
explicitly mocked may still execute real operations. Use plan-only runs when
validating examples, especially modules with provisioners.

Successful mock plans do not establish service-side acceptance, full behavior
coverage or idempotency. For an approved real lifecycle test, confirm the Azure
subscription, use isolated state, review the saved plan, verify deployed
resources, check a follow-up plan, and obtain cleanup confirmation. Verify the
state is empty and document any soft-delete retention. Keep execution evidence
outside tracked documentation; retain only reusable test commands and coverage
limits in module READMEs.

**Mock tests use the same configuration files as deployment examples**:

```
examples/
├── <category>/
│   └── <service>/
│       └── 100-simple-service/
│           ├── configuration.tfvars     # Used for both deployment and mock tests
│           └── README.md
└── tests/
    └── mock/
        └── e2e_plan.tftest.hcl          # Test framework (validates syntax)
```

### Configuration Pattern

**Examples** (`examples/<category>/<service>/`):
- Production-ready configuration patterns
- Key-based resource references for deployment
- Same files used for mock tests (validates syntax)
- Example: `resource_group = { key = "rg1" }`

### Why This Works

**Mock tests validate syntax without creating resources**: The test framework uses mock providers to validate that Terraform can generate a valid plan without actually connecting to Azure.

**Same configuration for both**: Since mock tests only validate syntax and planning, the same key-based references work perfectly for both deployment and testing.

## When to Run Mock Tests

**MANDATORY scenarios:**

1. **After creating a new module** - Before marking work complete
2. **After updating a module** - To catch regressions
3. **Before committing changes** - To validate all changes work together
4. **After fixing variable references** - To confirm corrections

### ⚠️ CRITICAL: Mock Tests vs Real Deployments

**Mock tests validate syntax only** - they don't deploy to Azure.

**For real deployments**, run Terraform from the examples directory. There are two
flows; choose one:

1. **Helper flow (`terraform_with_var_files`)** - quick plan, apply, and destroy. The
   helper (`~/.local/share/terraform/scripts/terraform_with_var_files.sh`) loads every
   `*.tfvars` file in the given directory, runs `terraform init`, selects or creates the
   workspace passed with `--workspace` (default `default`), runs `terraform validate`,
   and then runs `terraform <action>` with those var files. It adds `-auto-approve` only
   for `apply`/`destroy` when `--auto auto` is passed. It does **not** support `-out`
   saved plans or `-destroy` plans, so use the direct flow below when a reviewed saved
   plan is required.

   ```bash
   # ✅ CORRECT - helper flow (--dir is relative to the current directory)
   cd examples
   source ~/.local/share/terraform/scripts/terraform_with_var_files.sh
   terraform_with_var_files \
     --dir ./chaos_studio/100-simple-chaos-target \
     --action plan \
     --workspace <isolated-workspace>
   ```

2. **Direct flow (saved plans)** - run `terraform -chdir=examples init`, `workspace`,
   `plan -out=<file>`, and `apply <file>` yourself with explicit `-var-file` arguments
   (see the verification steps below). This is the flow the repository workflows use,
   for example `.github/workflows/standalone-regressor-tf100.yaml` plans with
   `-var-file=<example>/*.tfvars` and `-out=<plan file>` and applies that saved plan.

**For mock tests**, use terraform test command:

```bash
# ✅ CORRECT - For syntax validation (no Azure connection)
terraform -chdir=examples \
  test \
  -test-directory=./tests/mock \
  -var-file=./chaos_studio/100-simple-chaos-target/configuration.tfvars \
  -verbose
```

Mock examples contain fake Azure resource IDs that don't exist in your subscription.

## How to Execute Mock Tests

**Standard Mock Test Command**:
```bash
cd examples
terraform test \
  -test-directory=./tests/mock \
  -var-file=./<category>/<service>/100-example/configuration.tfvars \
  -verbose
```

**Example for chaos_studio module**:
```bash
cd examples
terraform test \
  -test-directory=./tests/mock \
  -var-file=./chaos_studio/100-simple-chaos-target/configuration.tfvars \
  -verbose
```

**Alternative (single command)**: Use `terraform -chdir=examples test ...` if you don't want to change directories.

### ⚠️ CRITICAL: Azure Subscription Verification (for real plan/apply/destroy only)

**Mock tests require no Azure CLI, login, token, or subscription** because they
use mock providers. Do not perform Azure authentication preflight commands for a
mock test.

For a real lifecycle test, a normal authenticated `az login` session is
sufficient for Terraform's Azure CLI authentication. An access token request or
direct ARM REST preflight is not required and must not be run.

1. Run the read-only subscription check:

   ```bash
   az account show \
     --query "{name:name,id:id,state:state}" \
     -o json
   ```

2. Present the exact returned subscription **name**, **id**, and **state** to the
   user. Require an explicit approval that all three values are correct and that
   the subscription is the intended target. Do not infer approval, and do not
   continue if the command fails or the subscription state is not `Enabled`.
3. Only after that confirmation, export the confirmed subscription ID for
   Terraform. Substitute the exact approved ID:

   ```bash
   export ARM_SUBSCRIPTION_ID="<confirmed-subscription-id>"
   ```

4. Use isolated state for the lifecycle test. Select a dedicated backend
   workspace or key and ensure it cannot overwrite shared or production state.
   Make no edits to existing Azure source resources. The saved-plan commands in
   steps 5-8 use the direct flow and run from the `examples` directory:

   ```bash
   cd examples
   terraform init
   terraform workspace select <isolated-workspace> || terraform workspace new <isolated-workspace>
   ```

5. Save and review the apply plan before asking for apply approval. Pass every
   variable file of the example explicitly:

   ```bash
   terraform plan \
     -var-file=./<category>/<service>/<NNN>/configuration.tfvars \
     -out=apply.tfplan
   terraform show -no-color apply.tfplan
   ```

6. Obtain separate, explicit user approval after the saved plan is reviewed.
   Apply only that approved plan (a saved plan already contains the variables):

   ```bash
   terraform apply apply.tfplan
   ```

7. Verify the deployed resources and run a follow-up plan with the same
   `-var-file` arguments. For cleanup, create and review a saved destroy plan:

   ```bash
   terraform plan -destroy \
     -var-file=./<category>/<service>/<NNN>/configuration.tfvars \
     -out=destroy.tfplan
   terraform show -no-color destroy.tfplan
   ```

8. Obtain separate, explicit approval for the reviewed destroy plan, then apply
   it:

   ```bash
   terraform apply destroy.tfplan
   terraform state list
   ```

   Confirm the state list is empty. Document any service-specific soft-delete
   retention or resources that could not be removed, and retain cleanup evidence
   outside tracked documentation. Never treat plan creation or apply approval as
   destroy approval.

   The helper flow cannot produce saved plans: `terraform_with_var_files --action
   apply|destroy` runs `terraform apply|destroy` directly (add `--auto auto` only
   after the corresponding plan has been reviewed and approved), then verify with
   `--action output` or `terraform state list`.

### Basic Test Execution

```bash
# Navigate to examples directory
cd /path/to/terraform-azurerm-caf/examples

# Initialize Terraform (required first time or after module changes)
terraform init -upgrade

# Run mock test for a specific example (NO subscription needed)
terraform test \
  -test-directory=./tests/mock \
  -var-file=./<category>/<service>/<example_number>/configuration.tfvars \
  -verbose
```

### Example Commands

```bash
# Test chaos_studio module
cd examples
terraform init -upgrade
terraform test \
  -test-directory=./tests/mock \
  -var-file=./tests/chaos_studio/100-simple-chaos-target-mock/configuration.tfvars \
  -verbose

# Note: Use mock examples from tests/ directory, not deployment examples
# Mock examples have direct IDs, deployment examples have key-based references

# If testing deployment example (for actual deployment planning):
terraform test \
  -test-directory=./tests/mock \
  -var-file=./chaos_studio/100-simple-chaos-target/configuration.tfvars \
  -verbose

# Note: Deployment examples may fail in mock tests if they depend on
# remote_objects that aren't populated during mock testing
```

## Expected Output

### ✅ Success

```
tests/mock/e2e_plan.tftest.hcl... in progress
  run "test_plan"... pass
tests/mock/e2e_plan.tftest.hcl... tearing down
tests/mock/e2e_plan.tftest.hcl... pass

Success! 1 passed, 0 failed.
```

### ❌ Failure

```
tests/mock/e2e_plan.tftest.hcl... in progress
  run "test_plan"... fail
╷
│ Error: Reference to undeclared input variable
│
│   on ../modules/category/service/variables.tf line 10:
│   10:   name = var.wrong_variable_name
│
│ An input variable with the name "wrong_variable_name" has not been declared.
╵
```

## Common Mock Test Errors and Solutions

### Error 1: Reference to Undeclared Input Variable

**Error message:**
```
Error: Reference to undeclared input variable
An input variable with the name "managed_redis" has not been declared.
```

**Cause:** Using resource-specific variable names instead of generic `var.settings`

**Solution:** Update all variable references to use `var.settings`

**Example fix:**
```hcl
# ❌ WRONG
name = var.managed_redis.name

# ✅ CORRECT
name = var.settings.name
```

**Files to check:**
- `modules/<category>/<module>/<module>.tf` - Main resource file
- `modules/<category>/<module>/locals.tf` - Local variable definitions
- `modules/<category>/<module>/diagnostics.tf` - Diagnostics configuration

### Error 2: Reference to Undeclared Local Value

**Error message:**
```
Error: Reference to undeclared local value
A local value with the name "tags" has not been declared.
```

**Cause:** Missing or incorrect local variable definitions

**Solution:** Ensure standard locals pattern is implemented in `locals.tf`:

```hcl
locals {
  module_tag = {
    "category/module_name" = basename(abspath(path.module))
  }

  tags = merge(var.base_tags, local.module_tag, try(var.settings.tags, null))

  location = coalesce(
    try(var.settings.location, null),
    try(var.location, null),
    try(var.resource_group.location, null),
    try(var.resource_groups[try(var.settings.resource_group.lz_key, var.client_config.landingzone_key)][try(var.settings.resource_group.key, var.settings.resource_group_key)].location, null)
  )

  resource_group_name = coalesce(
    try(var.settings.resource_group_name, null),
    try(var.resource_group.name, null),
    try(var.resource_groups[try(var.settings.resource_group.lz_key, var.client_config.landingzone_key)][try(var.settings.resource_group.key, var.settings.resource_group_key)].name, null)
  )
}
```

### Error 3: Invalid Reference in Dynamic Block

**Error message:**
```
Error: Invalid reference
A reference to a resource type must be followed by at least one attribute access
```

**Cause:** Using reserved keywords (e.g., `module`) as iterator names in dynamic blocks

**Solution:** Rename iterator to avoid reserved keywords

**Example fix:**
```hcl
# ❌ WRONG - 'module' is a reserved keyword
dynamic "origins" {
  for_each = try(var.settings.origins, {})
  iterator = module
  
  content {
    name = module.value.name
  }
}

# ✅ CORRECT - Use descriptive name
dynamic "origins" {
  for_each = try(var.settings.origins, {})
  iterator = origin
  
  content {
    name = origin.value.name
  }
}
```

### Error 4: Module Not Installed

**Error message:**
```
Error: Module not installed
This module is not yet installed. Run "terraform init" to install all modules required by this configuration.
```

**Cause:** Terraform not initialized or module changes not recognized

**Solution:**
```bash
cd examples
terraform init -upgrade
```

**When to run:**
- First time testing
- After creating new module
- After modifying module source paths
- After changing required_providers

### Error 5: Invalid for_each Argument

**Error message:**
```
Error: Invalid for_each argument
The given "for_each" argument value is unsuitable
```

**Cause:** for_each receiving null or non-map/set value

**Solution:** Ensure proper default values with try()

**Example fix:**
```hcl
# ❌ WRONG - Can receive null
for_each = var.settings.optional_blocks

# ✅ CORRECT - Defaults to empty map
for_each = try(var.settings.optional_blocks, {})
```

### Error 6: Cycle Error (Circular Dependency)

**Error message:**
```
Error: Cycle: module.resource1, module.resource2
```

**Cause:** Circular dependency between modules

**Solution:**
1. Review dependency chain
2. Use explicit `depends_on` if needed
3. Restructure resource references
4. Check for mutual dependencies in remote_objects

**Example fix:**
```hcl
# Add explicit dependency order
resource "azurerm_resource_a" "example" {
  # ...
  
  depends_on = [azurerm_resource_b.example]
}
```

## Debugging Failed Tests

### Step-by-Step Debugging Process

1. **Read the full error message**
   - Note the file and line number
   - Identify the variable or resource causing the issue

2. **Check the module file**
   ```bash
   # Open the file mentioned in error
   code modules/<category>/<module>/<file>.tf
   ```

3. **Verify variable names**
   - All references should use `var.settings.*`
   - NOT `var.managed_redis.*` or other resource-specific names

4. **Check locals.tf exists and is complete**
   - Must have: module_tag, tags, location, resource_group_name

5. **Validate example configuration**
   ```bash
   # Open the example tfvars
   code examples/<category>/<module>/100-*/configuration.tfvars
   ```

6. **Check variable definitions**
   ```bash
   # Verify variable is defined in module
   code modules/<category>/<module>/variables.tf
   ```

7. **Re-run test after fix**
   ```bash
   cd examples
   terraform test -test-directory=./tests/mock -var-file=./<path>/configuration.tfvars -verbose
   ```

## Mock Test Workflow

```
┌─────────────────────────────────────┐
│  1. Make Changes to Module          │
└─────────────────┬───────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│  2. Navigate to examples/           │
│     cd examples                     │
└─────────────────┬───────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│  3. Initialize Terraform            │
│     terraform init -upgrade         │
└─────────────────┬───────────────────┘
                  │
                  ▼
┌─────────────────────────────────────┐
│  4. Run Mock Test                   │
│     terraform test ...              │
└─────────────────┬───────────────────┘
                  │
          ┌───────┴───────┐
          │               │
          ▼               ▼
    ┌─────────┐     ┌─────────┐
    │  PASS   │     │  FAIL   │
    └────┬────┘     └────┬────┘
         │               │
         │               ▼
         │     ┌──────────────────┐
         │     │  5. Debug Error  │
         │     │  - Read message  │
         │     │  - Check file    │
         │     │  - Fix issue     │
         │     └────┬─────────────┘
         │          │
         │          ▼
         │     ┌──────────────────┐
         │     │  6. Re-test      │
         │     └────┬─────────────┘
         │          │
         └──────────┴──────────────┐
                                   │
                                   ▼
                          ┌─────────────────┐
                          │  7. Commit      │
                          └─────────────────┘
```

## Testing Multiple Examples

If a module has multiple examples, test each one:

```bash
cd examples

# Test all examples for a module
for config in ./<category>/<module>/*/configuration.tfvars; do
  echo "Testing: $config"
  terraform test -test-directory=./tests/mock -var-file="$config" -verbose
  if [ $? -ne 0 ]; then
    echo "FAILED: $config"
    break
  fi
done
```

## Integration with CI/CD

Mock tests are also run in GitHub Actions workflows. Ensure your example is added to the appropriate workflow file:

- `.github/workflows/standalone-scenarios.json`
- `.github/workflows/standalone-scenarios-additional.json`
- `.github/workflows/standalone-compute.json`
- `.github/workflows/standalone-networking.json`
- `.github/workflows/standalone-dataplat.json`

## Best Practices

1. **Always test before committing** - Catches issues early
2. **Test after every change** - Even small changes can break things
3. **Fix root causes** - Don't comment out failing code
4. **Keep tests passing** - Never commit code that breaks tests
5. **Test all examples** - If module has multiple examples, test each one
6. **Document test commands** - In module README.md for other developers

## Quick Reference Commands

```bash
# Initialize
cd examples && terraform init -upgrade

# Test single example
terraform test -test-directory=./tests/mock -var-file=./path/to/configuration.tfvars -verbose

# Test with detailed output
TF_LOG=DEBUG terraform test -test-directory=./tests/mock -var-file=./path/to/configuration.tfvars -verbose

# Clean state between tests
rm -rf .terraform/ .terraform.lock.hcl
terraform init -upgrade
```

## Checklist

Before marking testing complete:

- [ ] Navigated to `examples/` directory
- [ ] Ran `terraform init -upgrade`
- [ ] Executed mock test for each example
- [ ] All tests pass successfully
- [ ] Fixed any errors found
- [ ] Verified no regression in existing examples
- [ ] Ready to commit changes

## When Mock Tests Fail

**DO:**
- ✅ Read the full error message carefully
- ✅ Check the exact file and line number
- ✅ Verify variable naming (use `var.settings`)
- ✅ Ensure standard locals are complete
- ✅ Fix the root cause in the module
- ✅ Re-test after each fix

**DON'T:**
- ❌ Ignore test failures
- ❌ Comment out failing code
- ❌ Skip testing "small changes"
- ❌ Commit broken tests
- ❌ Assume tests will pass in CI if they fail locally
