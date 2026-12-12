resource "azurerm_monitor_action_group" "billing_email" {
  name                = "personal-billing-email"
  resource_group_name = data.azurerm_resource_group.main.name
  short_name          = "billingalert"
  location            = "global"

  email_receiver {
    name                    = "teamy-gmail"
    email_address           = "TeamDman9201@gmail.com"
    use_common_alert_schema = true
  }

  tags = {
    partition  = "Personal"
    managed_by = "Terraform"
    purpose    = "Subscription budget alerts"
  }
}
