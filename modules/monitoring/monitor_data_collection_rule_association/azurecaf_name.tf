resource "azurecaf_name" "dcra" {
  count         = var.settings.name != null ? 1 : 0
  name          = var.settings.name
  resource_type = "azurerm_monitor_data_collection_rule_association"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
