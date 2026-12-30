# [5.0.2](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/5.0.1...5.0.2) (2026-12-06)

## What's Changed

- feat(app\_insights): complete azurerm 5.16 coverage; standard\_web\_test now native @rfernandezdo (#278)
- chore(azurerm): bump provider constraint to ~> 5.16.0 @rfernandezdo (#276)
- Improve Copilot workflow guidance @rfernandezdo (#269)
- fix(examples): declare private\_endpoints in the api\_management variable type @rfernandezdo (#274)
- fix(ai-gateway): review follow-ups (typed settings, API Center rbac\_id/tags, docs) @rfernandezdo (#273)
- fix(app-insights): make legacy web test enabled optional @rfernandezdo (#271)
- fix(ci): isolate mock-only AI gateway examples and require azurecaf 4.1.0 for API Center @rfernandezdo (#272)
- Complete AI gateway composition and lifecycle-tested contracts @rfernandezdo (#270)
- Add AI gateway usage data infrastructure @rfernandezdo (#266)
- feat(apim): add AI backend routing and pools @rfernandezdo (#267)
- Add AI gateway Foundry platform support @rfernandezdo (#265)
- Add AI gateway private connectivity @rfernandezdo (#264)
- Add AI gateway observability integration @rfernandezdo (#262)
- Add AI gateway Event Hub platform support @rfernandezdo (#261)
- Complete API Management AI gateway integration @rfernandezdo (#260)

## 📖 Documentation

- docs: update changelog for 5.0.2 @[github-actions[bot]](https://github.com/apps/github-actions) (#275)
- docs: update changelog for 5.0.2 @[github-actions[bot]](https://github.com/apps/github-actions) (#253)
- docs: update changelog for 5.0.1 @[github-actions[bot]](https://github.com/apps/github-actions) (#212)

## 🧹 Maintenance

- build(deps): update azure/azapi requirement from ~> 2.13.0 to ~> 2.14.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#259)
- chore(deps): bump actions/setup-python from 6 to 7 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#202)
- build(deps): bump reviewdog/action-tflint from 1.25.0 to 1.29.0 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#257)

**Full Changelog**: https://github.com/aztfmodnew/terraform-azurerm-caf/compare/5.0.1...5.0.2

# [5.0.1](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/5.0.0...5.0.1) (2026-10-17)

## Unreleased

### Added

- **cognitive_services/cognitive_account_project**: Microsoft Foundry project module with direct, local, and remote parent-account references, managed identity, endpoints, and role outputs.
- **ai_services** and **cognitive_deployment**: AzureRM 5.14 throughput and network ACL contract coverage.
- **examples/ai_services/102-ai-gateway-foundry**: Integrated Foundry platform example with diagnostics and lower-layer RBAC.
- **apim/api_management_ai_backend**: managed-identity AI backend onboarding with direct and CAF-resolved AI endpoints using AzAPI 2.13.0.
- **apim/api_management_backend_pool**: weighted and prioritized backend pools with session affinity, failure response, reconnect action, and timeouts.
- **examples/apim/400-ai-gateway-routing**: generic APIM policy, fragment, named-value, AI backend, and pool composition.
- **integration/api_center**: Azure API Center service and complete catalog hierarchy using stable ARM 2024-03-01, system/user-assigned identity, specification import, direct/local/remote references, timeouts, and non-secret outputs.
- **examples/apim/500-ai-gateway-api-center-access-contract**: APIM AI API product, product/API association, approval-gated subscription, named quota/rate fragment, and API Center registration contract.

### Impact Analysis

- Existing AI Services and deployment addresses and inputs remain unchanged.
- Existing APIM backend resources remain unchanged; the new routing layer is additive and requires no migration.
- AI routing uses managed identity by default; example traces are limited to non-content operational metadata.
- The API Center layer is additive and uses no preview API or AzureRM resource.
- Products/access subscriptions, Logic App, Cosmos DB, and application code remain outside the routing refactor; the new 500 example only validates access contracts.

## What's Changed

- Skip SQL password and Key Vault helpers for Entra-only MSSQL servers @[copilot-swe-agent[bot]](https://github.com/apps/copilot-swe-agent) (#252)
- fix(modules): address stacked-PR review findings on settings contracts @rfernandezdo (#250)
- Address second review batch: API validation, typed shared objects and guidance @rfernandezdo (#249)
- Address first APIM review batch and strengthen test contracts @rfernandezdo (#248)
- Complete AzureAD membership timeouts and dependency resolution @rfernandezdo (#247)
- Complete standard availability test contracts and document classic migration @rfernandezdo (#246)
- Complete Application Insights configuration and root workspace references @rfernandezdo (#245)
- Fix API operation policy ID references @rfernandezdo (#244)
- Complete API Management user coverage @rfernandezdo (#243)
- Complete API Management subscription coverage @rfernandezdo (#242)
- Complete API Management product coverage @rfernandezdo (#241)
- Complete API Management logger coverage @rfernandezdo (#240)
- Complete API Management group coverage @rfernandezdo (#239)
- Complete API Management gateway API coverage @rfernandezdo (#238)
- Complete API Management gateway coverage @rfernandezdo (#237)
- Complete API Management diagnostic coverage @rfernandezdo (#236)
- Complete API Management custom domain coverage @rfernandezdo (#235)
- Complete API Management certificate coverage @rfernandezdo (#234)
- Complete API Management backend coverage @rfernandezdo (#233)
- Complete API Management API policy coverage @rfernandezdo (#232)
- Complete API Management operation tag coverage @rfernandezdo (#231)
- Complete API Management operation policy coverage @rfernandezdo (#230)
- Complete API Management API operation coverage @rfernandezdo (#229)
- Complete API Management API diagnostic coverage @rfernandezdo (#228)
- Complete API Management API coverage @rfernandezdo (#226)
- Complete API Management service coverage @rfernandezdo (#225)
- Complete Synapse Spark and SQL pool coverage @rfernandezdo (#224)
- Synapse workspace configuration coverage @rfernandezdo (#223)
- feature/machine learning legacy compute instance coverage @rfernandezdo (#222)
- feature/machine learning compute instance coverage @rfernandezdo (#221)
- Complete Machine Learning workspace coverage @rfernandezdo (#220)
- Complete Fabric Capacity module coverage @rfernandezdo (#219)
- Complete Databricks workspace module coverage @rfernandezdo (#218)
- Complete Databricks access connector module options @rfernandezdo (#217)
- Refresh root Azure provider constraints @rfernandezdo (#216)
- feature/module configuration coverage @rfernandezdo (#214)
- Update AzAPI modules and complete Network Security Perimeter @rfernandezdo (#213)

**Full Changelog**: https://github.com/aztfmodnew/terraform-azurerm-caf/compare/5.0.0...5.0.1

# Unreleased

## Features and fixes

- Add an Azure Monitor Private Link Scope module with scoped Log Analytics and
  Application Insights resources, `azuremonitor` private endpoints, combined
  object integration, an integrated five-zone private DNS example, and focused
  contract coverage.
- Update all active AzAPI module contracts to verified stable APIs, retaining
  the root AzAPI declaration and upgrading its version constraint to `~> 2.13.0`.
- Retain source-only AzAPI requirements in modules that directly use the provider,
  with version constraints and provider configuration centralized at the root.
- Complete network security perimeter profiles, rules, associations, links,
  logging configuration, outputs and timeouts; read Azure-created link references
  through data sources and preserve existing remote references during state migration.
- Extend ARO identity and network settings, web-test validation, private DNS
  resolution policy, invoice-section properties, SQL restore/retention options,
  secret metadata, failover policy and VNet peering properties.
- Fix managed database output and destroy-provisioner access for AzAPI v2 object
  outputs, omitted failover-policy defaults, and legacy billing tag mapping.
- Reuse existing scenarios, shared mock runner and mock-data file with
  AzAPI/external mocks, update existing examples, and document API
  selection and compatibility in module documentation. Add reusable AzAPI
  schema-validation and testing guidance to existing instructions and skills.
- Organize existing focused provider-compatibility and Event Grid tests under
  `examples/tests/unit/<category>/<module>`, preserving assertions and keeping
  shared scenario runners, mock data and pipelines unchanged by the relocation.
  Use plan-time mock outputs for ASE contracts instead of executing mock applies.

# [5.0.0](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.52.6...5.0.0) (2026-10-08)

## What's Changed

- Feature/update azurerm provider @rfernandezdo (#207)
- Fix changelog version for 4.52.7 @rfernandezdo (#200)
- Auto-format Terraform files @[github-actions[bot]](https://github.com/apps/github-actions) (#185)

## 📖 Documentation

- docs: update changelog for 5.0.0 @[github-actions[bot]](https://github.com/apps/github-actions) (#210)
- docs: update changelog for 4.52.7 @[github-actions[bot]](https://github.com/apps/github-actions) (#201)
- docs: update changelog for 4.53.0 @[github-actions[bot]](https://github.com/apps/github-actions) (#198)

## 🧹 Maintenance

- chore(deps): bump actions/setup-node from 6 to 7 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#192)
- chore(deps): bump actions/checkout from 6 to 7 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#183)
- chore(deps): bump actions/cache from 5 to 6 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#186)
- chore(deps): update azure/azapi requirement from ~> 2.10.0 to ~> 2.11.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#191)
- chore(deps): update hashicorp/azurerm requirement from ~> 4.77.0 to ~> 4.81.0 @[dependabot[bot]](https://github.com/apps/dependabot) (#193)
- chore(deps): bump actions/github-script from 7 to 9 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#181)
- chore(deps): bump peter-evans/create-pull-request from 7 to 8 in /.github/workflows @[dependabot[bot]](https://github.com/apps/dependabot) (#177)

**Full Changelog**: https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.52.6...5.0.0

## [4.51.3](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.51.2...4.51.3) (2026-04-15)


### Bug Fixes

* **ci:** align mkdocs deploy workflow with legacy gh-pages publishing ([#149](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/149)) ([8f5483b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8f5483b18c1bef5890d9464d7d561cce57664f95))
* **ci:** correct mkdocs deployment workflow with proper GitHub Pages authentication ([fefa955](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/fefa95581f9b424b6da90199747b6aefce712662))



## [4.51.2](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.51.1...4.51.2) (2026-03-20)


### Bug Fixes

* **azuread:** v3 compat - use object_id and fix appRoleAssignments endpoint ([6ef6096](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6ef6096c24cc9c5378926355713812ebc5cbdf2f))
* **subnet:** convert enforce_private_link_endpoint_network_policies bool to string for azurerm v4 ([ab353f6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ab353f6cef957e0c58e5fb1d2794849e09c4f033))



## [4.51.1](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.51.0...4.51.1) (2026-03-12)


### Bug Fixes

* add hashicorp/time to root required_providers ([7f75192](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7f751923834f15783bc3845e59909514a4bf94c9))
* address review comments for legacy slug support and docs link ([a868fbd](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/a868fbdf6c803e5a524e49c58573a4a8d29acbfd))
* **agent:** restore terraform tools and valid CAF agent names ([#136](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/136)) ([f740998](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f7409987c445d46ebc4058705f145872f91ece04))
* bump aztfmodnew/azurecaf constraints to >= 3.1.0 across all submodules ([aa387b6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/aa387b6858fe178249df65ecbf41b0e21c8ee3d0))
* bump azurecaf constraints to support use_legacy_slug ([68db460](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/68db460972bdc65b3e0c5572002eb452d682bed5))
* correct aadb2c validation with ternary to handle null ([a79d643](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/a79d64396db5fac4e555a83c9acce92a5ae1c336))
* correct suffixes fallback to use random_string.suffix, add default {} to aadb2c_directory optional map ([db7a683](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/db7a683a0cca889f62c84bea01617ddb68953ecb))
* handle null values in aadb2c for_each and suffixes local ([e1cb789](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e1cb7898d2ba0cf5741635953522663eb0b2678d))
* use try() in aadb2c validation to handle null aadb2c_directory ([ea34e9c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ea34e9c7b893151971d3b3adc583f944055da276))


### Features

* add use_legacy_slug support to mssql modules ([f0b7ffe](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f0b7ffe961593c8ac89e36970a5dd4c080c75351))



# [4.50.0](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.49.1...4.50.0) (2026-03-06)


### Features

* add use_legacy_slug support to mssql modules ([#131](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/131)) ([de0df81](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/de0df814eedd93ba3eb5e94b7545caca3726ac3f))



## [4.49.1](https://github.com/aztfmodnew/terraform-azurerm-caf/compare/4.49.0...4.49.1) (2026-02-28)


### Bug Fixes

* **aadb2c:** update aadb2c_directory validation to check for empty map instead of null ([c10d7f6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c10d7f6cc8e0351245deb9bd982165e4aea9744a))
* **active_directory_domain_service example:** update subnet configuration and DNS servers ([7240bf9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7240bf9e6bf69637c1191b4416c1ea94ef2e212f))
* address PR review comments ([16873bb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/16873bb4b0ce59b6b81a87494809a8c17e419004))
* **aks:** update dynamic block for_each to use variable settings directly ([80e4c7b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/80e4c7bad2b71041c000f37933b371d4ef432a09))
* **aks:** update dynamic for_each expressions to use variable settings directly ([c30fb3a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c30fb3a302bd05618d2ce258aa8b1cb5f91bc2d8))
* **analytics:** update azurecaf provider version constraint to allow greater flexibility ([5cec22d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5cec22dd9c611a433f14db73a383c749da382214))
* **apim:** update swagger urls to use petstore.swagger.io in apim examples ([fb23d2b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/fb23d2bbf4bc3087714ac6675a3cd52fffc10052))
* **aro:** update examples resource group key for test client ([1bfa34d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1bfa34d216308a8a54ca82f40a21b6786620c85e))
* **aro:** update region and version for Azure Red Hat OpenShift clusters in tfvars examples ([f766a6e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f766a6e57f61bd9c3884e838da1405406e205282))
* **azuread:** fix key vault secret retrieval and variables ([454d765](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/454d765b20e346c3479e5e1a077a319940128ee8))
* **azuread:** handle potential nil values in service principal names mapping ([6ff2e0d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6ff2e0db8a550b6577566e6cf1c921971f07cc86))
* **azuread:** improve for_each condition for group member resources ([09ecf06](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/09ecf06577610deacdcf54849b130d8710d51e75))
* **azuread:** simplify for_each conditions by removing unnecessary try calls ([d85802c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d85802cd3b622edc345b61a65c4f2a15ce3ac6ef))
* **azuread:** simplify for_each conditions for group member resources ([4441494](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/44414943b54f177d3aaf1e84d00e42b2ec52e00f))
* **azuread:** update for_each conditions for group member resources ([25a2490](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/25a2490e74c162163086dd48e229ad333a85e396))
* **azuread:** update group_object_id references to use object_id instead of id ([0fe99f7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0fe99f753af43b80e0ed1f41af1db8bfa5ab6113))
* **azurerm_key_vault_secret:** refine admin password key vault condition ([6d9d265](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6d9d2651dc7c89f21825ed44ce1ba54c87f860f0))
* **azurerm:** comment out resource_provider_registrations to avoid registration errors ([abd17be](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/abd17be449e379fdc4dc58ff7e1990f69f3c4020))
* **azurerm:** remove graceful_shutdown from virtual machine configuration and add comments for clarity ([700b032](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/700b0321224372d01ad086c46804fece0c48b800))
* **azurerm:** update azurerm provider version to 4.30.0 ([fb8b231](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/fb8b2315b744d576660cdf564972fb1a3dbdba1f))
* **cassandra:** update region2 to eastus for consistency in examples ([9329b9d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9329b9d2ad1625f1cdf5f98c9b51e1c838e4f133))
* **cdn:** add missing origin_host_header for origin configuration in example 200-full-setup-managed-certificates ([7672d8e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7672d8e39a235d5de8dd9e3e75988aea97b41ff0))
* **cdn:** correct module name and output for CDN Front Door profiles ([ef2f655](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ef2f6554a381c70420392e8fbcaff94effe1bf9f))
* **configuration:** comment out group3 to avoid integration test errors ([9062d51](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9062d510f5cd13e0a7f632a17aae65cdd5a6c7de))
* **configuration:** update Azure regions to correct values ([ffccd62](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ffccd621ff9e7933e0384b01187f661b6d552294))
* **configuration:** update region2 to correct Azure region ([e7b6c3e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e7b6c3ecdc4c5e0ca5e20ddacfea57f7d42230c3))
* correct virtual_subnets format in 400-storage-nsg-block example ([cbd34ea](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/cbd34eabd243238cdbef79944f71d241951ac8b9))
* **databases:** comment out lifecycle block to allow MSSQL database destruction ([3aa8df9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3aa8df92e8ed2b041ed9f74b453afbe55ed0434c))
* **databases:** correct indexing for storage account data retrieval ([47448d3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/47448d329018dfe46544eadcc5c456dfa42b5d73))
* **databricks:** update cluster configuration for Azure Databricks linked service ([4c629be](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4c629beb233a911a8f26041b3616d06d72322ff1))
* **diagnostics:** remove deprecated management policy rules from storage accounts ([3918983](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/39189839cae193c3c83cc3418b8f67e15c5e474d))
* **diagnostics:** remove deprecated retention_policy and enabled flag for metrics ([652ce24](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/652ce24b8e19cd45d51ad3ec69eea5b773f4c52f))
* **diagnostics:** remove deprecated retention_policy for logs and metrics ([ba9e237](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ba9e237f01c112a2f07e6a3233fc0c6077a4185c))
* **disk_encryption_set:** update key vault access policy to use array indexing for identity attributes ([3f428f7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3f428f783c7712df11425eb2ec5b3275c05a4b96))
* **doc:** Update module source and version across multiple examples; remove obsolete README files for machine learning and Redis Cache; adjust links to point to the main branch in GitHub repository. ([77bf02e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/77bf02e14ab7055a719760a3c8408f35c27ffeff))
* **example/114:** add missing network_interface_keys to linux vm settings ([63ff77f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/63ff77f874a2b083f58f8f857c4ce66f67fae24d))
* **example/114:** address Copilot review comments on PR [#122](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/122) ([3eab3dd](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3eab3ddeae236c0eb5660785bfce4ae495ee2f6e))
* **examples:** 103-vpn-site-to-site-connection, update SKU and allocation method for VPN Gateway ([7b95756](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7b95756119dfba5091444c5942e5dcf9192689c1))
* **examples:** format variable declaration for windows_web_apps in variables.tf ([75c62ec](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/75c62ecde94561d7b33f080c65ada37951ea4929))
* **examples:** update Application Insights configuration and rename web app for clarity in stack baseline web application with zone redundancy ([c8d0674](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c8d0674b3481a9f166dc3e5d6db5e9e898c8316e))
* **examples:** update RBAC role assignments for Key Vault access in cdn_frontdoor example ([e2924a8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e2924a834f2808d444d6636d1426e11d839feae7))
* **global_settings:** update default region for baseline web application example to Australia East ([bb94b3d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bb94b3d00461c9abba8339010ffe6de6c6ffa5a2))
* **grafana:** correct module source paths for diagnostics and private endpoints ([0bbf235](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0bbf235cf03e560cf506302bbef6dde38fec40af))
* **grafana:** correct resource type for azurecaf_name to use generic dashboard type ([2c4ebc4](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2c4ebc46e74b166b55e880fa36e9c30c57d3b43d))
* **keyvault:** keyvault_certificate_issuers added to locals ([bdc633f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bdc633fa6b649aeef5339dea92ae61279665c52c))
* **keyvaults:** enable purge protection for keyvaults in data protection example ([668a4c8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/668a4c89de06f3d56493bf9a5c3a81727474a4bd))
* **kubernetes_services:** update region2 to eastasia in tfvars example ([43d22b1](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/43d22b1684e2a26229aa9ea137b17bc8571c4ca4))
* **license:** update copyright year and attribution ([7dcfddb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7dcfddb9b223c498f4c5832a0f2a37452737cea4))
* **local_rulestack_certificate:** remove trailing space in key_vault_certificate_id assignment ([6bae9b3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6bae9b3e8cc0757176749668f2821e9dedf92500))
* **locals:** correct SQLAzure connection string format ([473b698](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/473b698efd9aa08ae7bca1b79506aa4b38212af8))
* **locals:** remove unused cdn_frontdoor_profile configuration ([dce9d05](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/dce9d05c651db93fe6eb0f497d2e357014ee2a71))
* **locals:** use coalesce for object_id assignment to handle null values ([2e04007](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2e040077ab7d187e249b3063b66b631cc6b8c972))
* **machine_learning:** disable SSH access to avoid public IP quota issues ([b772b05](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b772b05e834eccae0ca85e036488385739b3d00c))
* **management_policy:** correct filter reference for match_blob_index_tag and update timeouts handling ([8c14a30](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8c14a308e986465fe94e5059bd6f38ea98456e00))
* **management_policy:** correct handling of rules and filters in storage management policy ([2749814](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2749814e60ed717a5d3d21e0597de93db747dba8))
* **mongodb_databases:** update region settings to correct values ([6224621](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/62246217a3692874b2bac0f5f10747000547c370))
* **mssql_managed_database:** decode output properties for managed database ID retrieval ([352e94a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/352e94a2c780c9d3bd31f36d881b869258fc1186))
* **mssql_managed_database:** ensure random_length is set for managed database resource ([290cfa0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/290cfa0e98e62af41ea47bb6d3aee59ef7644aa4))
* **mssql_managed_database:** remove duplicate use_slug and ensure passthrough is set ([c5efbab](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c5efbabbf6aaf4a7b1b95ec11fe4439c92f0c170))
* **mssql_managed_instance:** remove duplicate use_slug and clean up locals ([50895e6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/50895e6f5f2cb9865c29a33be4a0d6d0ed599d32))
* **mssql_servers:** rename resources for consistency in Baseline web application example ([6acfa1b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6acfa1b01431bf86415f20f8d24176b60614d9d5))
* **mssql_server:** update object_id references to use object_id instead of id for Azure AD administrator ([876902c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/876902c1895c6e30ef5a3259239bcd74c1ddfb10))
* **mssql_server:** update public network access and minimum TLS version defaults ([9ec6c24](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9ec6c24e0533413398a38457ff021f1a66e3d2fe))
* **mssql_server:** update storage account names for consistency in examples ([259b30d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/259b30d79efdfe4113c5c3e5ffd79209989cc3d8))
* **mssql_vm:** remove unnecessary encryption_enabled assignment ([5f68711](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5f6871167b4c85ceb8275b51ccdf357fb6d27a1f))
* **mssql:** comment out db_permissions_with_logged_in block in mssql_databases.tfvars ([e2c1589](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e2c1589207ab7d7aff2d871124a96bf4379e80ec))
* **networking:** add active_directory_domain_service to remote_dns configuration ([3b5cecf](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3b5cecf39ec08a89758fa13fd9eeb0069149e397))
* **networking:** refine peer_virtual_network_gateway_id assignment logic ([d69afc8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d69afc8298cb7f03adb8dd93936bc11c58afacb1))
* **networking:** update remote_objects to avoid circular dependency in subnet service endpoint storage policies ([21b9680](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/21b968036f958215f16abbf181c61f0f38f8ae85))
* Optimize quota usage for ARO and AKS examples ([c67e83b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c67e83b4156739da6be87a7ab09f7a41d4f71f49))
* Optimize resource quotas for GitHub Actions tests ([b1a6914](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b1a6914ab3bd305d916853bdbf1f1b7940457362))
* **palo_alto:** correct resource references in diagnostics and fqdn_lists modules ([6f9f0b3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6f9f0b359e5556ec5c3b07d3a7dba306a47f5551))
* **palo_alto:** correct rulestack_id reference in local_rulestack_rule resource ([0c6ac2f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0c6ac2f5f06ffde008a2a6f0244480163c94bb83))
* **postgresql:** add key permissions for key vault secrets ([11ffafd](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/11ffafdf929bd307694cb404d15c5c7077d70244))
* **postgresql:** add lifecycle block to ignore changes for administrator username secret value ([50e3229](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/50e3229346b7a2fc4e711e2a2408ef41f58038e4))
* **postgresql:** handle null values for subnet and DNS zone IDs ([e31e5b2](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e31e5b2ac65e2ce10b755c82ce9c3fc4518aa1cf))
* **powerbi:** add extended timeouts for PowerBI Embedded resource provisioning ([1a40c0f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1a40c0fb8d6cb149b8c68c6aac078ccec384b6e3))
* **recovery_service:** handle null values for VM backup protection variables ([091e5d1](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/091e5d13e3969662322f58160b09583456b0d021))
* remove unsupported 'update' timeout from azurerm_chaos_studio_target ([5f51edb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5f51edb2e2ee78512020daac5c93ebb6a73e2c4e))
* resolve federated identity credential plan-time failures ([68a7796](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/68a779646a0a03762a7097c40691b12302868bcc)), closes [#2120](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2120) [#2110](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2110) [#2055](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2055) [#2118](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2118) [#2100](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2100) [#2104](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2104) [#2089](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2089) [#1863](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1863) [#2071](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2071) [#2079](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2079) [#1867](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1867) [#1951](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1951) [#2113](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2113) [#2066](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2066) [#2036](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2036) [#2064](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2064) [#2105](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2105) [#1974](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1974) [#2119](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2119) [#1868](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1868) [#1876](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1876) [#1875](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1875) [#2025](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2025) [#1915](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1915) [#1978](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1978) [#2106](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2106) [#2117](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2117) [#2110](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2110) [#2117](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2117) [#1954](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1954) [#2072](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2072) [#1919](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1919) [#1892](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1892) [#1898](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1898) [#1892](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1892) [#1898](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/1898) [#2016](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2016) [#2104](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/2104) [#124](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/124)
* **scripts:** change shell interpreter from sh to bash ([9e00cd1](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9e00cd16a2062edddab333f8ac442d35afcbbf52))
* **storage:** correct animation delay syntax in static website configuration ([640ac15](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/640ac15e7ba540ee15f970faec2c777ebbbd205d))
* terraform fmt ([98d8778](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/98d87786a583c0a84cbef43a2d7f68c006ee5080))
* **terraform:** fix formatting and alignment in main.tf and kubernetes_cluster.tf ([e1a339a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e1a339a6896ec13a618b6f46e405e480f8830fb4))
* **terraform:** improve identity handling in linux_function_app configuration ([bafe321](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bafe321370fd727996170931306d8d08884e78d1))
* **terraform:** remove unnecessary blank lines in azurad_groups.tfvars ([946ac14](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/946ac1417af682a79368ed91ffc6c15f10e478de))
* **terraform:** update azurerm provider version to 4.32.0 ([3ad0269](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3ad0269756a0e1081010ebdeb068a81d9750e73c))
* **terraform:** update azurerm provider version to 4.38.1 ([07b2469](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/07b2469468e99dcd3f6ed00b9cd1be06cdf19a27))
* **terraform:** update provider versions for azuread and azapi ([d74d07a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d74d07acd302ae99191bce8d59d7dfc22bbb489b))
* **terraform:** update provider versions for azurerm and azuread ([6b1f0ec](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6b1f0ec8bd47bd8dec3220c8a4c1d524e95ce018))
* **terraform:** update provider versions for azurerm and azuread ([1812632](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/18126325eec838e33b94b02295923107cc47c285))
* **trunk:** update CLI and plugin versions in trunk.yaml ([063b824](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/063b82418b109a689f38c6c8c1ceb9704adb0a90))
* update resource naming for consistency across the application ([23acae0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/23acae053f7ff3262b5f327e967918955db3f64c))
* update skills with correct MCP tool names and add MCP config ([02b52c4](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/02b52c46f8e58b8f605020b25d375a16fd4afaa3))
* Update VM sizes to Standard_F2s_v2 across multiple examples for improved  compatibility ([29be0db](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/29be0db2fb31bac828822d6a28b1ab08b1e2e8f3))
* **variables:** add type and descriptions for windows_web_apps and other variables in variables.tf ([6765563](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6765563aa9a4e8df0011e4ff8e2a39d83ee342fc))
* **variables:** correct formatting of description and type in global_settings variable ([cbbe160](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/cbbe160404f139d5e2dc8392fe944cd8852bbb1c))
* **variables:** update global_settings variable type to any and comment out object type definition ([e128ef3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e128ef3740c5f3dd09fec300a3ecbc2a2412d9a2))
* **virtual_machine:** correct keyvault assignment with try function ([b7ae31b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b7ae31bdc92603e802a178e5f7fb714b290091df))
* **virtual_machine:** update custom data template file path in example ([3fae980](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3fae98092f047c5b336539f1956c97363d2ceddb))
* **vm:** update admin password handling for Windows VMs ([ea299d2](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ea299d294efb157c719b6c4872a3d7aa8d0a4521))
* **webapp:** correct typo in connection string value assignment ([e1dc8d0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e1dc8d06a14bbc8c531939189c57a322c02662d7))
* **webapps_linux_function_app:** update remote_objects to include application_insights in linux_function_app module ([1f30fe7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1f30fe703745c71af7bffb74c2e562325a25b50b))
* **webapp:** simplify subnet_id assignment logic in private_endpoint module ([0564afc](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0564afc869f4a170a31f029658536365911a7e83))
* **weekly_dispatch:** correct scenario filename for Azure AD dispatch ([f003c6a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f003c6a16c5ae160f3718178094921d55db7d198))
* **workflow:** correct type definitions and formatting in landingzone scenarios YAML ([1f1039a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1f1039a55d4d9c0db9a5d46d509cac611218475a))
* **workflows:** example for vpn vnet2vnet added ([4cadd12](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4cadd12c0ecd895042717b927e6642e5fd71c331))
* **workflows:** remove continue-on-error from Terraform Apply step ([6a66fc2](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6a66fc2b1b215662575b6f54ae0a0aa952708775))
* **workflows:** update permissions and add concurrency to integration tests ([bbe2214](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bbe2214b42233d5b0288adb10ecf954317d248fd))
* **workflow:** update reviewdog/action-tflint to version 1.24.2 ([0b93589](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0b93589547155144df5e9bb934ce6142dcc1b4be))
* **workflow:** update Terraform version to 1.12.1 in weekly dispatch workflow ([eac5bdc](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/eac5bdcee0f25bf20b23cb6d8cae9382812686dc))


### Features

* Add Azure Bot Service example with WAF and Private Endpoint ([d428dfb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d428dfbae427ec3a8aba235b864dc1a4592f8a5a))
* Add Azure Bot Service module with MS Teams channel integration ([1ec577d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1ec577de0f0647823b073a8e12b1acd08a320611))
* Add Azure Front Door Static Website example with comprehensive configuration ([2d54695](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2d54695cbfe5c9a7610dd8432ea59ee2aefcde01))
* Add Azure Front Door Static Website example with comprehensive configuration ([c9da6be](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c9da6bee13e71fdf5162930c57aec77401ca8b27))
* add configuration and diagnostics for Front Door static website with WAF ([ce5b9a3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ce5b9a3267872c78fd6457694e40270380e0ae0e))
* Add Linux Web App with Deployment Slots example ([4004c6a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4004c6a13e130e2bfeb02946553bf454d3c09b4f))
* add linux_web_apps variable and reference in module ([68c2d2b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/68c2d2be19aa9d3544dd7bf53f04dd18fefb7289))
* Add Palo Alto NGFW VNet Local Rulestack module and related configurations ([0932bbf](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0932bbf970cb599d99a44f3b1b74163eb68c0888))
* Add simple Linux Web App example with configuration and deployment instructions ([635e82e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/635e82ea4849fbbd2119b20120e0be16ce995b25))
* add support for Linux Web Apps in remote objects ([02dbb6b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/02dbb6bb7c2df60b655f5b8f544f47bbd8435abf))
* Add support for Subnet Service Endpoint Storage Policies ([4aa7e26](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4aa7e26afaf755f9f9f5037dc5de61bfc18f81d0))
* Add Windows Function App and Slot Modules ([9726a23](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9726a23d54444ada934a840ed7c36346357aca49))
* **agents:** add new agents for module building, updating, and remote state orchestration ([c333db8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c333db890e4988e1894a9df55b8bade9d2851f1f))
* **ai_services:** add AI services module with configuration and diagnostics ([1380226](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/138022656c6aaa235e84bc943ab586d7ec466ff4))
* **ai_services:** enhance configuration by adding networking parameters and refining formatting ([b3317df](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b3317df9e4d70aec5196b14716d5170e8f78d542))
* **ai_services:** update AI services module with new configuration files and improved output descriptions ([33952ce](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/33952ce2470797d203e2e18295ee54ce20b4347d))
* **aiexclude:** add .aiexclude file to specify ignored Terraform files and directories ([9f18658](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9f186589dd9abfd7aac6869d9f7af6e2bbcdafb0))
* **aks:** update default values for network policy and role-based access control settings ([f223d0d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f223d0de18a31a962633d0c5e77fd954a2a8e7fe))
* **analytics:** add Azure Fabric Capacity module with configuration and outputs ([5db4c90](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5db4c90c073460dc39a4f3c2ba054c1c323d3b68))
* **app_insights:** add type definitions for resource group and settings variables ([a8bcf6d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/a8bcf6da9b4766306c40db7617dcc67b33558247))
* **app_insights:** add type definitions for variables in Application Insights module ([609bbda](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/609bbda32f5382196e9da6b3bcbf33b4d31bb95b))
* **application_gateway:** add managed identity and key vault integration ([1d909cc](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1d909ccc435e613b00964f9836d7d5e72d39273b))
* **application_gateway:** add rate limiting parameters to custom rules ([7973621](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7973621d11535a87b71d4be4db0545126fe14e5d))
* **application_gateway:** add SKU name and tier to application gateway module ([805be13](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/805be13278de8a78457cfed0ddace2c48b645494))
* **application_gateway:** add support for multiple .tfvars files and dynamic backend pool resolution ([41d9b7d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/41d9b7dee30f80fbca4cf762eafe6e9055d6dd09))
* **application_gateway:** update SKU options and add timeouts configuration ([821819e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/821819e2e374cbbb21af63dee57fcca98d9de5d9))
* **application-insights:** update instrumentation key and connection string retrieval logic ([8a11695](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8a11695d10fbab0e0198763587bd904e5a19b5ac))
* **auth:** enhance authentication settings for Linux and Windows web apps ([af5d07e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/af5d07ee18e95d363d9c8afc62106dcfea339249))
* **azuread:** add descriptions and types for group and member object IDs ([1af3134](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1af3134e4d1cd501668817601d665a8e063060d3))
* **azuread:** add mock data for azuread_service_principal configuration ([08ba826](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/08ba826d8098fd7e96cc31e120fa140afda3229c))
* **azuread:** add provider configurations for groups and members modules ([7f9ebe2](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7f9ebe212b4acbbae134f90e476e89d76df274b4))
* **azuread:** add providers configuration for Azure AD membership module ([8cfc8d5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8cfc8d5597ee8244553d9134f1c4700fb3f4dcab))
* **azuread:** add support for Azure AD service principal names ([0a24faf](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0a24faf5aa0a0adab06a7c1eb9b595317f6b52da))
* **azurerm:** add force delete option for databricks workspace ([6e14b3a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6e14b3a7d78349201ea3b789f9fd4df7ff5a18e1))
* **bot:** add Application Gateway configuration for Azure Bot with WAF protection ([5143fde](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5143fde3f10e5e62f56e2813827f6f48a582890c))
* **bot:** add Key Vault and managed identity configurations for SSL certificates ([3ba4c4d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3ba4c4d4c2f6c864f43ba5fb0ccc67b7ffa7788a))
* **cache:** add Azure Managed Redis module with configuration and diagnostics ([86631b7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/86631b7ab730493de96ed78765469e14459716ee))
* **cdn_frontdoor:** add full setup configuration with managed certificates ([591c55d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/591c55d634eca7190afedd004844af17a01295d0))
* **cdn_frontdoor:** add full setup example with custom certificates and RBAC configuration ([3b44aa2](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3b44aa2cd0760b985115feea307b7ef0e330fce9))
* **cdn_frontdoor:** enhance custom domain and certificate management ([254e15b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/254e15bcb062e8faf5ec0a7a12c96ad37157fa71))
* **cdn_frontdoor:** implement dynamic actions and conditions for CDN Front Door rules ([aa9d1d5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/aa9d1d5071218fed5bf928f8422f074c009d80f8))
* **cdn_frontdoor:** rename full setup configuration for CDN Front Door profiles ([d327bf8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d327bf8b5e8d56b5d21b86b8a34dc0d5f0a84ee2))
* **cdn:** add CDN Front Door profile scenarios to workflow ([08f603e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/08f603ed577ebd12de71190a712b9df127b37b2e))
* **cdn:** add diagnostics module and locals configuration ([edf9f8d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/edf9f8dbf3b305444fa940d36ec8415921587a4c))
* **cdn:** add diagnostics module and locals configuration ([926e591](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/926e5919285395bd80acc4ec3a38730e7d00bc98))
* **cdn:** add diagnostics module and update tags handling ([e53698c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e53698c8d7485c9dbf4859c7912c11a6f0862622))
* **cdn:** add lifecycle rules to prevent premature destruction of origins and origin groups ([9d3472c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9d3472cb8a55d5a8f9fe3a19fc069f734cdaa88d))
* **cdn:** add pre-validated custom domain support and update TLS configuration ([496452c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/496452c54a6081a7835c71a9318042a3a91b2b1f))
* **cdn:** enhance Front Door profile with storage account integration and diagnostics updates ([036e154](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/036e154f4a8e68b70082c7adf6847d705acbe967))
* **cdn:** implement azurerm_cdn_frontdoor_route and related resources ([5a81b7e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5a81b7e82da53dd6c50ac4d141e3c1d86948b09e))
* **cdn:** Implement CDN Front Door Custom Domain and related resources ([28969bf](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/28969bf667b715459f8f24354a01c07ffb45c87c))
* **cdn:** update firewall and security policies with new remote object references ([dd9d0c7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/dd9d0c797658059a0593cb4f4d1e1d9c142c0447))
* **chaos_studio:** add capability, experiment, and target resources ([8dea157](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8dea157b2a3cae3c6590fe5dafddb8607688eb72))
* **chaos_studio:** add storage account network disruption example ([56efb99](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/56efb9996add30cd4c3b19efbac231adae7ff290))
* **cleanup:** add cleanup steps for Databricks managed resource groups and Recovery Services Vaults ([1feffd9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1feffd9745d8d9ce74e0ffef504e780c71aecefa))
* **compute/virtual_machine:** add Import/ImportSecure support for managed disks ([baadbc3](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/baadbc3599b5fa6ccad85b8866e65f588cad86e7)), closes [#118](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/118) [#118](https://github.com/aztfmodnew/terraform-azurerm-caf/issues/118)
* **compute:** add configuration for Linux VM with NAT Gateway for GitHub Actions agent ([b94cedb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b94cedbae3e23001cad05977e7e224be13543d57))
* **container_app:** add custom domain support and enhance container app configuration ([5f1d64d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5f1d64d2b0156bcabfcd19958f3a48a6df50a32e))
* **container_app:** add support for init containers and service binds in container app configuration ([0c90020](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0c90020fb46f91a1ec48aaf7e46d93c331f0aef4))
* **databases:** add azurecaf_name resource for managed databases ([45bdd75](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/45bdd75db81af8b98a6e9fe83fa0b767f9acb70b))
* **databases:** add lifecycle block to prevent destruction of MSSQL database ([ffcca63](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ffcca63a5a6d5cff9174042cb7d611dd5f23346e))
* **databases:** add sample name to MSSQL database configuration and correct TLS version typo ([2ebd8fe](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2ebd8fe2cbc24700d18ba99e56d348362ae6b130))
* **databricks:** add force delete option for databricks workspace ([7eafc30](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7eafc308b6995e98afcd8f2a120fde2c2a72427b))
* **diagnostics:** add initial Terraform configuration for diagnostics module ([abf465f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/abf465f67006ea8e10dccf7ee1fd568182219cca))
* **diagram:** add automatic commit of updated infrastructure diagram ([cd4fa09](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/cd4fa094c814ee7f9a814819233e3f3ad615a4f9))
* **docs:** add comprehensive Module Development Guide ([4e2bb84](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4e2bb8449319d16ca5b4546682fe5d4296df7db8))
* **docs:** add comprehensive Object ID resolution flow for CAF framework ([3cc793d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3cc793d2872410ca6211e0699fd657d609c1d5b0))
* **docs:** add GitHub Actions workflow for deploying MkDocs documentation ([854a6e5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/854a6e530a427db08de8bffc921ffb9a0d363506))
* **docs:** improve dependency tracking and reorganize grafana module ([365227a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/365227a5698902c5ef7ca5a282378994beab4de8))
* **docs:** update README and tfvars files for clarity and production readiness ([3138a8b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3138a8b59caf1a09a5b4b66859ccc8d8ab043d5d))
* Enhance Active Directory Domain Service module with trust configuration and notifications ([a38fa6a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/a38fa6ae291a95e401a5afe39514d75cc4eb0509))
* Enhance CDN Front Door Profile module with Azure CAF integration ([8a10b9a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8a10b9a674bc1debe35cec8db68c251d4dd3fb70))
* Enhance Palo Alto Cloud NGFW configuration with Private Endpoint support ([3c778ad](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3c778ad5e15a74b48ec2e90722ae04ab6346bd14))
* **examples:** add Azure Subnet Service Endpoint Storage Policy example and configuration ([164b684](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/164b684d7c5de1d588960336e4080dfddde2e58f))
* **examples:** add configuration for managed identities and MSSQL databases ([0d172db](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0d172dbda99bf9ae74b0a186717e5d7cf5c24c33))
* **examples:** add database migration projects and network manager admin rule collections to module ([8a7b947](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8a7b9479fb5d0994f1db1c5c8592a5f31f3b8579))
* **examples:** add private DNS configuration and service plan enhancements for baseline web application ([28531f7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/28531f7b7b56214be94204ecfb16627329811d6c))
* **examples:** add README and main.tf for Azure AD B2C example ([4e6960c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4e6960c960235208e78b13205c6a05613466d14c))
* **examples:** add static web app examples with custom domain configuration ([cdec539](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/cdec53963f86f8b97a226cbb0ae32ebfadae6d10))
* **examples:** update Palo Alto Cloud NGFW example with registration and troubleshooting steps ([e980010](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e98001006063c6963af638c80edd0b58f990525f))
* **fix:** add deleted monitoring variable ([d8e3078](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d8e3078d09d317750d35e18c266b9346ec61d143))
* **frontdoor:** add Azure Front Door and WAF patterns documentation ([510437c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/510437c73fa00ed4b9e77ba92496961bff196ba2))
* **global_settings:** add clean_input to global_settings locals ([d05567c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d05567ca024f2674e56ca07adfde8b20e47bc2b1))
* **grafana:** add Azure Managed Grafana module with configuration and outputs ([d304ec9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d304ec952ea65f16441a0ffcb0a7d821b605170b))
* **grafana:** add example configurations for Grafana setup and private endpoint ([97b4352](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/97b435294ea803dafa3442d9a2dca1d077c8cae9))
* **grafana:** add initial Grafana module configuration ([019457d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/019457de361615110625f421f8ed6b952031df62))
* **grafana:** refactor Grafana module structure and add dashboard support ([0569f1e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0569f1e1828f461d47431b324435d3de88614b65))
* **identity:** add configuration files for Active Directory Domain Services setup ([752db93](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/752db93e3919ff6507d1c3ca6a9349d035905059))
* **instructions:** add AI coding guidelines for Azure CAF examples ([3fd9a9d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3fd9a9d540aca5a4343d42dc4b916fcfcf161e55))
* **instructions:** add submodule dependency pattern and resolution guidelines ([1f2b587](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1f2b5874a984cdd2ee972b9cad3472465d694e48))
* **instructions:** enhance global settings and client configuration documentation ([64defa9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/64defa92a4c3ca2dcbcb97969380c9ac09192cdd))
* **instructions:** update dependency resolution patterns for multi-type scenarios ([70d2ea8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/70d2ea8dfcf3c0e6f3dc87acf18a83a2a6e3d3ae))
* Introduce Palo Alto NGFW module with Local Rulestack support ([9f31167](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9f31167e6c8994d5c73e379393055ea784732c71))
* **linux_function_app:** add private endpoint support to Linux Function App module ([849b621](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/849b62176a61ca6451a408cdcac3008012b79dd1))
* **linux_web_app:** fixed application gateway configurations for web app in example ([63c7a02](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/63c7a0267e1c9bd97aa4f783af34bb02c49c95dc))
* **logs:** add centralized Log Analytics workspace for Application Gateway and WAF diagnostics ([d760b00](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d760b006b059ff4c8e0f7ca029a8b471aa5eb74e))
* **mcp:** add gpt-4.1 model to allowed models list ([827b75e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/827b75e66610f7213be1b3a5f08c1e63d10ead64))
* **monitoring:** enhance target_resource_id logic for autoscale settings ([c89bd98](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c89bd9831e7e0f274c628cfd0db6ec33e2b081e5))
* **ms_teams_channel:** add dynamic timeouts block for resource configuration ([bee0edf](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bee0edf09d97dcf2ba083fa33a6e3d1f796079cb))
* **mssql_server:** add content type and expiration settings for SQL admin password secret ([8ea6bc5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8ea6bc5478a160927c9342de1678d679a04fb8e9))
* **mssql:** add support for Microsoft Entra integrated authentication and set permissions for logged-in users ([202055a](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/202055a6e562175d3454581898c4ef9256017712))
* **network:** add dynamic timeouts configuration for network interfaces ([c1ae2c7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c1ae2c7cef572dd55ec1c0e6dd7362735df53dc9))
* **networking:** add subnet delegation for Palo Alto NGFW configuration ([6de55d7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6de55d7ec40c598661d54aa8a4d1a533a30c16e1))
* **networking:** add virtual network gateway configurations and connections for Vnet2Vnet ([ae086b9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/ae086b9242c1a4cddc663ecc75440a8223d0bb6c))
* **networking:** enhance application gateway configuration with virtual subnets support ([57d06e0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/57d06e05aaf1bea1894cf36c1c186705d4bde480))
* **networking:** update subnet service endpoint storage policy configuration ([6902d85](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6902d856162e04a3625a7c348d805d33728539d1))
* **nsg:** add network security group rules for AADDS replication ([5f37dd5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5f37dd5034ecb511d89b03d643cd9e855176b20b))
* **outputs:** add rbac_id output for Linux and Windows function apps ([47e15a7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/47e15a775a0f403e19e8574be0a166d3f371b04f))
* **outputs:** remove commented documentation from output.tf ([0d554b0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0d554b00d4213e8d89dab67ea4f996cc9a25eab5))
* **palo_alto:** add DNAT rules for SSH, HTTP, and HTTPS access ([29da85d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/29da85dda10da51fe7e5f2e25e9d6810894cde83))
* **palo_alto:** add local rulestack certificate resource with dynamic timeouts ([4b07e63](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4b07e634bc3739008158319decc5471b83031af3))
* **palo_alto:** enhance configuration for DNAT and subnet management ([714b317](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/714b3173a2b989a1cb4d14e4aac8f8830c72cf67))
* **palo_alto:** enhance destination NAT configuration in cloudngfw with Panorama ([259beeb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/259beebfe2e5dd326095dc823dcc16e505014cff))
* **palo_alto:** update local rulestack handling and output values ([c98ac7e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/c98ac7e82ffdff2fbf52e796ff2d8052ba0c4422))
* **palo_alto:** update module references and enhance diagnostics configuration ([e4642b6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e4642b6e63ea6c661d3e3df01a1ffc16a097551a))
* **palo_alto:** update notification settings and enhance VM IP resolution ([bf0c0fb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bf0c0fb256e7882f2fc3a166ad7b78097615c34e))
* **palo_alto:** Update Palo Alto Cloud NGFW and Local Rulestack modules ([f06aace](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f06aacebe49e688e5e062acfa9936ab597d995ef))
* **private_endpoint:** enhance output variables with descriptions, add timeouts support and some oarameters ([0cb8737](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0cb8737f41edb847192f7af7d98f47533808f168))
* **purge:** enhance backup vault deletion process and resource group cleanup ([4cb53ee](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/4cb53ee2a999ec9d12fb73d2b82c5fb61b6a2fdf))
* **recovery-vault:** add recovery service and vault configurations with best practices ([05b9a59](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/05b9a59f8d6257a5822fc875ac49d71187710f2d))
* **release-drafter:** enhance changelog formatting and add new categories ([b372873](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b37287391ce42d6e9e3edfb4d73d5428fcc46588))
* **release-drafter:** enhance release automation workflow and changelog generation ([98cb3c5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/98cb3c5239c801ec9af7dfe2350363c54039e889))
* **roles:** add support for linux and windows function apps in local variables ([f8f3468](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f8f346824b5ff1099b03a5fcd22a42ca24dc0cca))
* **root-module-integration:** add comprehensive skill for integrating Terraform modules into Azure CAF framework ([89a3bfa](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/89a3bfa407a89d7fcd3fa96af19a4115756311bb))
* **route_server:** add route server module and configuration ([b5b5674](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b5b567455801c5ad82c5edd569a55c6342672007))
* **route_server:** update route server configuration and outputs ([347a8eb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/347a8eb5e4f8984fd34739e6f9a4577f2383cad3))
* **settings:** add chat model sampling configuration for GitHub Copilot ([eb8d9bd](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/eb8d9bd7b68f1a6084a465861a987eb8e67b2f40))
* **shutdown_schedule:** enhance notification settings validation ([7ab99a4](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7ab99a463e3b373542b1afad3bfa49b6d2615bad))
* **sql:** add SQL connection configuration structure ([86c00a1](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/86c00a19bb7f086813e6b2191f3858113200df0e))
* **static_site:** update resource types to azurerm_static_web_app ([5517208](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/551720841fc3b5950362ce4bd79a56f1cdfe9302))
* **storage:** add static website support for Azure Storage Accounts ([996a570](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/996a57099bc2378cd3ce4a0910bdf377fd2c1530))
* **storage:** enhance backup and recovery configurations ([03dcab8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/03dcab85b02ff4ac029550bee8f9905e54c3faaf))
* **storage:** enhance management policy with additional rules and actions ([1a246b0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1a246b0dc68ebe7f726cf34cf1345bcefad447ad))
* **subnet:** add default outbound access control variable ([96e98cb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/96e98cb194336e7de39412d31157a8c1c3e6c348))
* **synapse:** enable managed virtual network and enhance key vault secret configuration ([f1072cb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f1072cb352b9d4b9c93f4d1b10b7a71471cdf2c6))
* **terraform:** add backup vault and Cosmos DB SQL database locals ([f69427e](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f69427e428b69456fb19cdea8ff273120db20856))
* **terraform:** add Windows Web App module with configuration and outputs ([3ecc944](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/3ecc944db10cd0cbc0fcb3bef80f80ae29580f0f))
* **tflint:** add initial configuration for TFLint ([2acc555](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2acc555627c1cf6fd54d323737c91dffdce08934))
* update example generator and module builder instructions ([7eedd05](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7eedd05055cb34ab60c2cf8e94042db765107480))
* update provider references to aztfmodnew/azurecaf for consistency ([fc9650b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/fc9650bab0b495cbd6921e866e4a42f8cc6fae2c))
* **variables:** add analytics configuration variable ([f3d4999](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f3d4999b48b536eef606279efeb42de6de659903))
* **variables:** enhance global_settings and cloud variable descriptions with additional endpoints ([89241cc](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/89241cc8f80c134d829404b5d5239d6d9db29b21))
* **variables:** enhance global_settings and settings variable descriptions for clarity and detail ([7143072](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7143072cd5f49ae20502b590b5407ae77d2328d9))
* **variables:** enhance global_settings variable description and structure ([d08339b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d08339bd4ff20faa7a1fe5b28d9fa0e8f929a089))
* **variables:** update global_settings and aadb2c variable types and descriptions for clarity ([46523c7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/46523c7498459fb2aecdec4cb84e9ce4f51c3c5a))
* **variables:** update global_settings type and enhance aadb2c_directory description and validation ([bf8bf22](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/bf8bf22765927c66a7927c620a784f059d0a4657))
* **vm:** add dynamic timeouts configuration for Linux virtual machines ([5e24935](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5e249354cf3805fd7fd6a5027aa632a6f93ce375))
* **vscode:** add initial configuration for Terraform MCP server ([a9c45a8](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/a9c45a831f08a39c9dfcd3f8e995238d615c1e94))
* **vscode:** enable Terraform indexing and language server support ([84c95e0](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/84c95e070a83d1b03ded4f6786402097dd1793e8))
* **webapp:** add dynamic connection string locals for various database types ([87a23a5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/87a23a591ee7234d74021dfbaadb09ed6de8256b))
* **webapp:** add multiple example configuration files for Windows web apps ([f07f3c7](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/f07f3c784701a3dc9e5211867bbe891e24d129d7))
* **webapp:** add Terraform configuration files for Windows web app slots ([9bfe61f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/9bfe61f59341e43c663bfe96f4607035605a83dc))
* **webapps:** add application insights to remote_objects in Windows Web Apps module ([8abf6e6](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8abf6e617ed022a870354c03038e1a338ef086eb))
* **webapps:** add Linux function apps support ([76f4919](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/76f491903c9d9eb1005f9112ae0c97c434a678ba))
* **webapps:** add service plan and linux function apps modules and example configurations ([e5631bb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/e5631bb62962548423772dcd71711ddfd57a898b))
* **webapps:** add SQL connection configuration and update application insights retrieval logic ([41e7341](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/41e7341490692844bd5a751b54fdcfdc7abaf3b8))
* **webapps:** add Windows Web App module with private endpoint support and configuration updates ([5abe721](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5abe721246e7b61a885bf2d1abf348aaba8d468e))
* **webapps:** implement support for Linux function apps with configuration and resource definitions ([992c12f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/992c12f3fcab630c1e603bb3a8eb213b8c4174cb))
* **webapp:** update SQL connection handling to use connection strings array ([8c3aca4](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/8c3aca4bddf4113df5747c71252143edeaf7f6f3))
* **windows_web_webapps:** add baseline highly available zone-redundant web application example with necessary configurations ([7703c2d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/7703c2d1db6700df47e5fd92ecb39b188fc4903f))
* **workflow:** add changelog generation workflow ([5184a94](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/5184a9466a889203ecf44fca67237d244f6a3a9c))
* **workflow:** add infrastructure diagram generation and upload steps ([1f7d10f](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/1f7d10f9a3ec86dd98589f09d26d17a27500e502))
* **workflow:** add standalone-compute-premium scenario to manual dispatch options ([717c725](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/717c72587a7b3b6ffe1ea5604ac7f3341860a1f4))
* **workflows:** add AI services configuration file to standalone scenarios ([adf1b92](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/adf1b92279060e91622aabc8c13b5c6cf101f403))
* **workflows:** add GitHub Actions workflows for chaos studio tests ([3271371](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/327137175f9866792b5c9459f6a2141ee09334f1))
* **workflows:** add manual scenario dispatch workflow with input options ([0645afb](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/0645afb1b910e8cae38c9685bddff734ee486d71))
* **workflows:** add PR bot-tests workflow for automated testing ([6dac076](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/6dac076b6419532ce8645a1452dcd55ba2998c86))
* **workflows:** add standalone compute premium workflow and update existing configurations ([d675d3d](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d675d3d4d1de4664374d04de3a287fdbf6bc4d49))
* **workflows:** add standalone compute premium workflow and update existing configurations ([b209a6c](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/b209a6c692460e80edf05ec380b92973d6ad4d24))
* **workflows:** add standalone-bot option to manual scenario dispatch ([2e2db72](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/2e2db72013fec9e64ff6d30b191f9f72e9fddf2d))
* **workflows:** add standalone-bot scenario and update networking scenarios ([d72153b](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/d72153b83f166257a0fad0b047787b810c5b2c08))
* **workflows:** add Terraform format workflow for feature branches ([dd8eb19](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/dd8eb19513c0c98d4d13e92180563f3532e0b07b))
* **workflows:** update web app configurations to use linux_web_app and linux_function_app ([64a97d9](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/64a97d9f2ffbbe4574ebd116f8e3c544b333773f))


### Reverts

* **ci:** remove example 114 from standalone-compute.json ([47555f5](https://github.com/aztfmodnew/terraform-azurerm-caf/commit/47555f5abfa6fb04f87e15033cec322ab5a1cb76))
