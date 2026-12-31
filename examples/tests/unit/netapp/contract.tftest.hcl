mock_provider "azurerm" {}
mock_provider "azurecaf" {}

variables {
  global_settings = {
    prefixes      = ["caf"]
    random_length = 3
    passthrough   = false
    use_slug      = true
    tags = {
      environment = "test"
    }
  }
  client_config = {
    landingzone_key = "local"
  }
  location            = "westeurope"
  resource_group_name = "rg-sap-netapp-test"
  base_tags = {
    workload = "sap"
  }
  vnets = {
    local = {
      spoke_sap = {
        subnets = {
          sap_netapp = {
            id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.Network/virtualNetworks/vnet-sap/subnets/snet-sap-netapp"
          }
        }
      }
    }
  }
  managed_identities = {
    local = {
      anf_uami = {
        id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.ManagedIdentity/userAssignedIdentities/uami-anf"
      }
    }
  }
}

run "backward_compatible_minimal_nfs_account" {
  command = plan

  module {
    source = "../modules/netapp"
  }

  variables {
    settings = {
      name = "sap-legacy"
      pools = {
        hana_pool = {
          name          = "hana-premium"
          service_level = "Premium"
          size_in_tb    = 4
          volumes = {
            hana_data = {
              name                = "hana-data"
              volume_path         = "hana-data"
              vnet_key            = "spoke_sap"
              subnet_key          = "sap_netapp"
              protocols           = ["NFSv4.1"]
              storage_quota_in_gb = "1024"
            }
          }
        }
      }
    }
  }

  assert {
    condition     = azurerm_netapp_account.account.location == "westeurope"
    error_message = "Legacy minimal NetApp configuration must continue to plan cleanly."
  }
}

run "modern_sap_hana_netapp_azurerm_5_16_features" {
  command = plan

  module {
    source = "../modules/netapp"
  }

  variables {
    settings = {
      name = "sap-hana-prod"
      identity = {
        type                  = "UserAssigned"
        managed_identity_keys = ["anf_uami"]
      }
      pools = {
        hana_pool = {
          name                = "hana-premium"
          service_level       = "Premium"
          size_in_tb          = 4
          qos_type            = "Manual"
          encryption_type     = "Double"
          cool_access_enabled = false
          volumes = {
            hana_data = {
              name                       = "hana-data"
              volume_path                = "hana-data"
              vnet_key                   = "spoke_sap"
              subnet_key                 = "sap_netapp"
              protocols                  = ["NFSv4.1"]
              storage_quota_in_gb        = 1024
              zone                       = "1"
              network_features           = "Standard"
              security_style             = "unix"
              throughput_in_mibps        = 256
              snapshot_directory_visible = false
              large_volume_enabled       = false
              data_protection_advanced_ransomware = {
                protection_enabled = true
              }
            }
          }
        }
      }
    }
  }

  assert {
    condition     = length(azurerm_netapp_account.account.identity[0].identity_ids) == 1
    error_message = "Expected resolved UserAssigned managed identity ID on NetApp account."
  }

  assert {
    condition     = azurerm_netapp_account.account.identity[0].type == "UserAssigned"
    error_message = "Expected UserAssigned identity type on NetApp account."
  }
}

run "modern_netapp_volume_azurerm_5_16_attributes" {
  command = plan

  module {
    source = "../modules/netapp/volume"
  }

  variables {
    account_name  = "ana-sap-hana"
    pool_name     = "anp-hana-premium"
    service_level = "Premium"
    subnet_id     = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.Network/virtualNetworks/vnet-sap/subnets/snet-sap-netapp"
    tags = {
      workload = "sap"
    }
    settings = {
      name                       = "hana-data"
      volume_path                = "hana-data"
      protocols                  = ["NFSv4.1"]
      storage_quota_in_gb        = 1024
      zone                       = "1"
      network_features           = "Standard"
      security_style             = "unix"
      throughput_in_mibps        = 256
      snapshot_directory_visible = false
      large_volume_enabled       = false
      data_protection_advanced_ransomware = {
        protection_enabled = true
      }
    }
  }

  assert {
    condition     = azurerm_netapp_volume.volume.zone == "1"
    error_message = "Expected Availability Zone 1 on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.network_features == "Standard"
    error_message = "Expected Standard network_features on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.throughput_in_mibps == 256
    error_message = "Expected throughput_in_mibps = 256 on NetApp volume."
  }

  assert {
    condition     = azurerm_netapp_volume.volume.data_protection_advanced_ransomware[0].protection_enabled == true
    error_message = "Expected Advanced Ransomware Protection enabled on NetApp volume."
  }
}

run "netapp_snapshot_policy_and_backup_submodules" {
  command = plan

  module {
    source = "../modules/netapp"
  }

  variables {
    proximity_placement_groups = {
      local = {
        sap_hana_ppg = {
          id = "/subscriptions/00000000-0000-0000-0000-000000000000/resourceGroups/rg-sap-netapp-test/providers/Microsoft.Compute/proximityPlacementGroups/ppg-sap-hana"
        }
      }
    }
    settings = {
      name = "sap-hana-avg"
      pools = {
        hana_pool = {
          name          = "hana-premium"
          service_level = "Premium"
          size_in_tb    = 4
        }
      }
      snapshot_policies = {
        hana_snap = {
          name    = "hana-daily-snap"
          enabled = true
          daily_schedule = {
            snapshots_to_keep = 7
            hour              = 2
            minute            = 0
          }
        }
      }
      backup_vaults = {
        hana_bkv = {
          name = "hana-backup-vault"
        }
      }
      backup_policies = {
        hana_bkp = {
          name                    = "hana-backup-policy"
          daily_backups_to_keep   = 7
          weekly_backups_to_keep  = 4
          monthly_backups_to_keep = 12
          enabled                 = true
        }
      }
      volume_groups_sap_hana = {
        hana_vg = {
          name                   = "sap-hana-vg"
          application_identifier = "SH1"
          group_description      = "SAP HANA Application Volume Group for SH1"
          volumes = {
            data = {
              name                          = "sh1-data"
              volume_path                   = "sh1-data"
              volume_spec_name              = "data"
              service_level                 = "Premium"
              storage_quota_in_gb           = 1024
              throughput_in_mibps           = 256
              protocols                     = ["NFSv4.1"]
              security_style                = "unix"
              pool_key                      = "hana_pool"
              vnet_key                      = "spoke_sap"
              subnet_key                    = "sap_netapp"
              proximity_placement_group_key = "sap_hana_ppg"
              export_policy_rules = {
                rule1 = {
                  rule_index      = 1
                  allowed_clients = "10.30.1.0/24"
                  nfsv41_enabled  = true
                }
              }
              data_protection_snapshot_policy = {
                snapshot_policy_key = "hana_snap"
              }
            }
            log = {
              name                          = "sh1-log"
              volume_path                   = "sh1-log"
              volume_spec_name              = "log"
              service_level                 = "Premium"
              storage_quota_in_gb           = 512
              throughput_in_mibps           = 256
              protocols                     = ["NFSv4.1"]
              security_style                = "unix"
              pool_key                      = "hana_pool"
              vnet_key                      = "spoke_sap"
              subnet_key                    = "sap_netapp"
              proximity_placement_group_key = "sap_hana_ppg"
              export_policy_rules = {
                rule1 = {
                  rule_index      = 1
                  allowed_clients = "10.30.1.0/24"
                  nfsv41_enabled  = true
                }
              }
            }
          }
        }
      }
    }
  }

  assert {
    condition     = contains(keys(module.snapshot_policies), "hana_snap")
    error_message = "Expected hana_snap snapshot policy module."
  }

  assert {
    condition     = contains(keys(module.backup_vaults), "hana_bkv") && contains(keys(module.backup_policies), "hana_bkp")
    error_message = "Expected NetApp backup vault and backup policy modules."
  }

  assert {
    condition     = contains(keys(module.volume_groups_sap_hana), "hana_vg")
    error_message = "Expected SAP HANA Application Volume Group module."
  }
}
