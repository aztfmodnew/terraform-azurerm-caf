
resource "azurerm_private_dns_zone" "private_dns" {
  name                = var.name
  resource_group_name = local.resource_group_name
  tags                = local.tags

  dynamic "soa_record" {
    for_each = var.soa_record == null ? [] : [var.soa_record]

    content {
      email        = soa_record.value.email
      expire_time  = try(soa_record.value.expire_time, null)
      minimum_ttl  = try(soa_record.value.minimum_ttl, null)
      refresh_time = try(soa_record.value.refresh_time, null)
      retry_time   = try(soa_record.value.retry_time, null)
      ttl          = try(soa_record.value.ttl, null)
      tags         = try(soa_record.value.tags, null)
    }
  }
}


resource "azurerm_private_dns_a_record" "a_records" {
  # Preserve static keys with computed IPs, including the legacy null records input.
  for_each = lookup(merge({}, var.records), "a_records", {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))
  records             = each.value.records
}

resource "azurerm_private_dns_aaaa_record" "aaaa_records" {
  for_each = try(var.records.aaaa_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))
  records             = each.value.records
}

resource "azurerm_private_dns_cname_record" "cname_records" {
  for_each = try(var.records.cname_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))
  record              = each.value.records
}

resource "azurerm_private_dns_mx_record" "mx_records" {
  for_each = try(var.records.mx_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))

  dynamic "record" {
    for_each = each.value.records

    content {
      preference = record.value.preference
      exchange   = record.value.exchange
    }
  }
}

resource "azurerm_private_dns_ptr_record" "ptr_records" {
  for_each = try(var.records.ptr_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))
  records             = each.value.records
}

resource "azurerm_private_dns_srv_record" "srv_records" {
  for_each = try(var.records.srv_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))

  dynamic "record" {
    for_each = each.value.records

    content {
      priority = record.value.priority
      weight   = record.value.weight
      port     = record.value.port
      target   = record.value.target
    }
  }
}

resource "azurerm_private_dns_txt_record" "txt_records" {
  for_each = try(var.records.txt_records, {})

  name                = each.value.name
  private_dns_zone_id = azurerm_private_dns_zone.private_dns.id
  ttl                 = each.value.ttl
  tags                = merge(local.tags, try(each.value.tags, {}))

  dynamic "record" {
    for_each = each.value.records

    content {
      value = record.value.value
    }
  }
}