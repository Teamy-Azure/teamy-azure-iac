resource "azuread_application_registration" "main" {
  display_name     = "teamy-email"
  description      = "Read-only-first multi-provider email CLI (https://github.com/TeamDman/teamy-email)"
  sign_in_audience = "AzureADMultipleOrgs"
}
