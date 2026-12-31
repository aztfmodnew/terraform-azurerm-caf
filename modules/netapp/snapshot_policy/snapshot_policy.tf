resource "azurecaf_name" "snapshot_policy" {
  name          = var.settings.name
  prefixes      = var.global_settings.prefixes
  resource_type = "azurerm_netapp_snapshot_policy"
  random_length = var.global_settings.random_length
  clean_input   = true
  passthrough   = var.global_settings.passthrough
  use_slug      = var.global_settings.use_slug
}

resource "azurerm_netapp_snapshot_policy" "snapshot_policy" {
  name                = azurecaf_name.snapshot_policy.result
  location            = var.location
  resource_group_name = var.resource_group_name
  account_name        = var.account_name
  enabled             = try(var.settings.enabled, true)
  tags                = var.tags

  dynamic "hourly_schedule" {
    for_each = try(var.settings.hourly_schedule, null) == null ? [] : [var.settings.hourly_schedule]

    content {
      snapshots_to_keep = hourly_schedule.value.snapshots_to_keep
      minute            = hourly_schedule.value.minute
    }
  }

  dynamic "daily_schedule" {
    for_each = try(var.settings.daily_schedule, null) == null ? [] : [var.settings.daily_schedule]

    content {
      snapshots_to_keep = daily_schedule.value.snapshots_to_keep
      hour              = daily_schedule.value.hour
      minute            = daily_schedule.value.minute
    }
  }

  dynamic "weekly_schedule" {
    for_each = try(var.settings.weekly_schedule, null) == null ? [] : [var.settings.weekly_schedule]

    content {
      snapshots_to_keep = weekly_schedule.value.snapshots_to_keep
      days_of_week      = weekly_schedule.value.days_of_week
      hour              = weekly_schedule.value.hour
      minute            = weekly_schedule.value.minute
    }
  }

  dynamic "monthly_schedule" {
    for_each = try(var.settings.monthly_schedule, null) == null ? [] : [var.settings.monthly_schedule]

    content {
      snapshots_to_keep = monthly_schedule.value.snapshots_to_keep
      days_of_month     = monthly_schedule.value.days_of_month
      hour              = monthly_schedule.value.hour
      minute            = monthly_schedule.value.minute
    }
  }

  dynamic "timeouts" {
    for_each = try(var.settings.timeouts, null) == null ? [] : [var.settings.timeouts]

    content {
      create = try(timeouts.value.create, null)
      read   = try(timeouts.value.read, null)
      update = try(timeouts.value.update, null)
      delete = try(timeouts.value.delete, null)
    }
  }
}
