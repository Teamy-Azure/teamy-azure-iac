output "application" {
  description = "Registered multi-tenant public client application for teamy-email."
  value = {
    client_id      = azuread_application_registration.main.client_id
    object_id      = azuread_application_registration.main.object_id
    application_id = azuread_application_registration.main.id
  }
}
