variable "data_factory" {
  type    = any
  default = {}
}

variable "data_factory_pipeline" {
  type    = any
  default = {}
}

variable "data_factory_trigger_schedule" {
  type    = any
  default = {}
}

variable "data_factory_dataset_azure_blob" {
  type    = any
  default = {}
}

variable "data_factory_dataset_cosmosdb_sqlapi" {
  type    = any
  default = {}
}

variable "data_factory_dataset_delimited_text" {
  type    = any
  default = {}
}

variable "data_factory_dataset_http" {
  type    = any
  default = {}
}

variable "data_factory_dataset_json" {
  type    = any
  default = {}
}

variable "data_factory_dataset_mysql" {
  type    = any
  default = {}
}

variable "data_factory_dataset_postgresql" {
  type    = any
  default = {}
}

variable "data_factory_dataset_sql_server_table" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_azure_blob_storage" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_cosmosdb" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_web" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_mysql" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_postgresql" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_sql_server" {
  type    = any
  default = {}
}

variable "data_factory_linked_service_azure_databricks" {
  type    = any
  default = {}
}

variable "data_factory_integration_runtime_self_hosted" {
  type    = any
  default = {}
}

variable "data_factory_integration_runtime_azure_ssis" {
  type    = any
  default = {}
}
