variable "mssql_servers" {
  type    = any
  default = {}
}

variable "mssql_managed_instances" {
  type    = any
  default = {}
}

variable "mssql_managed_instances_secondary" {
  type    = any
  default = {}
}

variable "mssql_databases" {
  type    = any
  default = {}
}

variable "mssql_managed_databases" {
  type    = any
  default = {}
}

variable "mssql_managed_databases_restore" {
  type    = any
  default = {}
}

variable "mssql_managed_databases_backup_ltr" {
  type    = any
  default = {}
}

variable "mssql_elastic_pools" {
  type    = any
  default = {}
}

variable "mssql_failover_groups" {
  type    = any
  default = {}
}

variable "mssql_mi_failover_groups" {
  type    = any
  default = {}
}

variable "mssql_mi_administrators" {
  type    = any
  default = {}
}

variable "mssql_mi_tdes" {
  type    = any
  default = {}
}

variable "mssql_mi_secondary_tdes" {
  type    = any
  default = {}
}

variable "synapse_workspaces" {
  type    = any
  default = {}
}

variable "databricks_workspaces" {
  type    = any
  default = {}
}

variable "databricks_access_connectors" {
  type    = any
  default = {}
}

variable "machine_learning_workspaces" {
  type    = any
  default = {}
}

variable "postgresql_flexible_servers" {
  type    = any
  default = {}
}

variable "cosmos_dbs" {
  type    = any
  default = {}
}

variable "database_migration_services" {
  type    = any
  default = {}
}

variable "database_migration_projects" {
  type    = any
  default = {}
}

variable "kusto_clusters" {
  type    = any
  default = {}
}

variable "kusto_databases" {
  type    = any
  default = {}
}

variable "kusto_attached_database_configurations" {
  type    = any
  default = {}
}

variable "kusto_cluster_customer_managed_keys" {
  type    = any
  default = {}
}

variable "kusto_cluster_principal_assignments" {
  type    = any
  default = {}
}

variable "kusto_database_principal_assignments" {
  type    = any
  default = {}
}

variable "kusto_eventgrid_data_connections" {
  type    = any
  default = {}
}

variable "kusto_eventhub_data_connections" {
  type    = any
  default = {}
}

variable "kusto_iothub_data_connections" {
  type    = any
  default = {}
}

variable "mysql_flexible_server" {
  type    = any
  default = {}
}

variable "cosmosdb_sql_databases" {
  type    = any
  default = {}
}

variable "cosmosdb_role_mapping" {
  type    = any
  default = {}
}

variable "cosmosdb_role_definitions" {
  type    = any
  default = {}
}

variable "azurerm_redis_caches" {
  type    = any
  default = {}
}

variable "app_config" {
  type    = any
  default = {}
}
