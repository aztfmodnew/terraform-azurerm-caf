variable "global_settings" {
  description = "Global settings object (see module README.md)."
  type        = any
}

variable "client_config" {
  description = "Client configuration object (see module README.md)."
  type        = any
}

variable "settings" {
  description = <<DESCRIPTION
    Settings object for the Application Insights smart detection rule. Configuration attributes:
      - name - (Required) The exact name of the built-in smart detection rule. It is used verbatim (no CAF naming). Possible values are Slow page load time, Slow server response time, Potential memory leak detected, Potential security issue detected, Long dependency duration, Degradation in server response time, Degradation in dependency duration, Degradation in trace severity ratio, Abnormal rise in exception volume and Abnormal rise in daily data volume.
      - application_insights_id - (Optional) The ID of the Application Insights component. Takes precedence over key-based references. Changing this forces a new resource to be created.
      - application_insights - (Optional) Key-based reference to the Application Insights component: key (Required) and lz_key (Optional, defaults to the current landing zone).
      - application_insights_key - (Optional) Shortcut for application_insights.key in the current landing zone (or application_insights.lz_key when set).
        One of application_insights_id, application_insights or application_insights_key must resolve to a component.
      - enabled - (Optional) Whether the rule is enabled. When omitted the provider default (true) applies.
      - send_emails_to_subscription_owners - (Optional) Whether subscription owners receive e-mail notifications. When omitted the provider default (true) applies.
      - additional_email_recipients - (Optional) A set of additional e-mail addresses to notify.
      - timeouts - (Optional) A timeouts object with optional create, read, update and delete duration strings.
      Attributes that are not declared below are silently ignored by Terraform's type conversion.
    DESCRIPTION
  type = object({
    name                    = string
    application_insights_id = optional(string)
    application_insights = optional(object({
      key    = string
      lz_key = optional(string)
    }))
    application_insights_key           = optional(string)
    enabled                            = optional(bool)
    send_emails_to_subscription_owners = optional(bool)
    additional_email_recipients        = optional(set(string))
    timeouts = optional(object({
      create = optional(string)
      read   = optional(string)
      update = optional(string)
      delete = optional(string)
    }))
  })
  validation {
    condition = contains([
      "Slow page load time",
      "Slow server response time",
      "Potential memory leak detected",
      "Potential security issue detected",
      "Long dependency duration",
      "Degradation in server response time",
      "Degradation in dependency duration",
      "Degradation in trace severity ratio",
      "Abnormal rise in exception volume",
      "Abnormal rise in daily data volume"
    ], var.settings.name)
    error_message = "settings.name must be one of: Slow page load time, Slow server response time, Potential memory leak detected, Potential security issue detected, Long dependency duration, Degradation in server response time, Degradation in dependency duration, Degradation in trace severity ratio, Abnormal rise in exception volume, Abnormal rise in daily data volume."
  }
}

variable "remote_objects" {
  description = "Remote objects map. remote_objects.application_insights (landing zone key => key => object with id) resolves key-based Application Insights references."
  type        = any
  default     = {}
}
