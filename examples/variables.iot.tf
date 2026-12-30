variable "digital_twins_instances" {
  description = "Digital Twins Instances"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_eventhubs" {
  description = "Digital Twins Endpoints Eventhubs"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_eventgrids" {
  description = "Digital Twins Endpoints Eventgrid"
  type        = any
  default     = {}
}

variable "digital_twins_endpoint_servicebuses" {
  description = "Digital Twins Endpoints Service Bus"
  type        = any
  default     = {}
}

variable "iot_security_solution" {
  type    = any
  default = {}
}

variable "iot_security_device_group" {
  type    = any
  default = {}
}

variable "iot_central_application" {
  type    = any
  default = {}
}

variable "iot_hub" {
  type    = any
  default = {}
}

variable "iot_hub_dps" {
  type    = any
  default = {}
}

variable "iot_hub_shared_access_policy" {
  type    = any
  default = {}
}

variable "iot_dps_certificate" {
  type    = any
  default = {}
}

variable "iot_dps_shared_access_policy" {
  type    = any
  default = {}
}

variable "iot_hub_consumer_groups" {
  type    = any
  default = {}
}

variable "iot_hub_certificate" {
  type    = any
  default = {}
}
