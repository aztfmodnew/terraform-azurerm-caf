resource "azurecaf_name" "egns" {
  name          = var.settings.name
  resource_type = "azurerm_eventgrid_namespace"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurecaf_name" "topic" {
  for_each      = var.settings.topics
  name          = each.value.name
  resource_type = "azurerm_eventgrid_namespace_topic"
  prefixes      = var.global_settings.prefixes
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}
