variable "servicebus_namespaces" {
  default = {}
  type    = any
}

variable "servicebus_topics" {
  type    = any
  default = {}
}

variable "servicebus_queues" {
  type    = any
  default = {}
}

variable "signalr_services" {
  type    = any
  default = {}
}

variable "eventgrid_domain" {
  type    = any
  default = {}
}

variable "eventgrid_topic" {
  type    = any
  default = {}
}

variable "eventgrid_event_subscription" {
  type    = any
  default = {}
}

variable "eventgrid_domain_topic" {
  type    = any
  default = {}
}

variable "eventgrid_system_topic" {
  type    = any
  default = {}
}

variable "eventgrid_system_event_subscription" {
  type    = any
  default = {}
}

variable "web_pubsubs" {
  description = "Configuration settings for Azure Web PubSub services."
  type        = any
  default     = {}
}

variable "web_pubsub_hubs" {
  type    = any
  default = {}
}

variable "eventgrid_namespaces" {
  type    = any
  default = {}
}
