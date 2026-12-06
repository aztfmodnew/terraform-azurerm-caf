resource "azurerm_application_insights_workbook_template" "workbook_template" {
  name                = azurecaf_name.workbook_template.result
  resource_group_name = local.resource_group_name
  location            = local.location
  template_data       = var.settings.template_data
  author              = var.settings.author
  localized           = var.settings.localized
  priority            = var.settings.priority
  tags                = merge(local.tags, try(var.settings.tags, null))

  dynamic "galleries" {
    for_each = var.settings.galleries

    content {
      name          = galleries.value.name
      category      = galleries.value.category
      order         = galleries.value.order
      resource_type = galleries.value.resource_type
      type          = galleries.value.type
    }
  }

  dynamic "timeouts" {
    for_each = var.settings.timeouts == null ? [] : [var.settings.timeouts]

    content {
      create = timeouts.value.create
      read   = timeouts.value.read
      update = timeouts.value.update
      delete = timeouts.value.delete
    }
  }
}
