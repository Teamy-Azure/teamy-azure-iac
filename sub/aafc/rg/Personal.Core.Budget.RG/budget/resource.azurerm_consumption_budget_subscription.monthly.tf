resource "azurerm_consumption_budget_subscription" "monthly" {
  name            = "personal-monthly-200"
  subscription_id = "/subscriptions/6cb7032f-2437-4f5e-91e8-676cb67e5444"
  amount          = 200
  time_grain      = "Monthly"

  time_period {
    start_date = "2026-12-01T00:00:00Z"
  }

  notification {
    enabled        = true
    threshold      = 50
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Actual"
    contact_groups = [azurerm_monitor_action_group.billing_email.id]
  }

  notification {
    enabled        = true
    threshold      = 80
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Actual"
    contact_groups = [azurerm_monitor_action_group.billing_email.id]
  }

  notification {
    enabled        = true
    threshold      = 100
    operator       = "GreaterThanOrEqualTo"
    threshold_type = "Forecasted"
    contact_groups = [azurerm_monitor_action_group.billing_email.id]
  }

  lifecycle {
    ignore_changes = [
      time_period[0].start_date,
      time_period[0].end_date,
    ]
  }
}
