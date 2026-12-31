#
# Managed identities from local, remote state, or direct IDs
#

locals {
  effective_identity = coalesce(var.identity, try(var.settings.identity, null), { type = null })

  managed_direct_identities = try(local.effective_identity.identity_ids, [])

  managed_local_identities = flatten([
    for managed_identity_key in try(local.effective_identity.managed_identity_keys, []) : [
      var.managed_identities[var.client_config.landingzone_key][managed_identity_key].id
    ]
  ])

  managed_remote_identities = flatten([
    for lz_key, value in try(local.effective_identity.remote, {}) : [
      for managed_identity_key in try(value.managed_identity_keys, []) : [
        var.managed_identities[lz_key][managed_identity_key].id
      ]
    ]
  ])

  managed_identities = distinct(concat(
    local.managed_direct_identities,
    local.managed_local_identities,
    local.managed_remote_identities
  ))
}
