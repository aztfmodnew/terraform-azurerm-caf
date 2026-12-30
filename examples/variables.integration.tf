variable "api_center" {
  description = "Map of composed Azure API Center services and catalog hierarchies. Each value is passed to modules/integration/api_center."
  type        = map(any)
  default     = {}
}
