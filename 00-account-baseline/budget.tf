# Budzet na poziomie management account obejmuje koszty calej organizacji
# (consolidated billing), wiec przyszle konta czlonkowskie tez beda objete.
resource "aws_budgets_budget" "monthly" {
  name         = "lab-monthly-cost"
  budget_type  = "COST"
  limit_amount = tostring(var.monthly_budget_usd)
  limit_unit   = "USD"
  time_unit    = "MONTHLY"

  # Alerty na koszty juz poniesione
  dynamic "notification" {
    for_each = var.alert_thresholds
    content {
      comparison_operator        = "GREATER_THAN"
      threshold                  = notification.value
      threshold_type             = "PERCENTAGE"
      notification_type          = "ACTUAL"
      subscriber_email_addresses = [var.alert_email]
    }
  }

  # Alert prognozy: AWS przewiduje przekroczenie budzetu w tym miesiacu
  notification {
    comparison_operator        = "GREATER_THAN"
    threshold                  = 100
    threshold_type             = "PERCENTAGE"
    notification_type          = "FORECASTED"
    subscriber_email_addresses = [var.alert_email]
  }
}
