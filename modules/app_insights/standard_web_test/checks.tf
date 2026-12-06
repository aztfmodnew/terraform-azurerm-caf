check "standard_web_test_configuration_ignored" {
  assert {
    condition     = try(var.settings.configuration.web_test, null) == null
    error_message = "settings.configuration.web_test is accepted for backward compatibility but ignored: the native standard web test resource does not support a raw WebTest document."
  }
}
