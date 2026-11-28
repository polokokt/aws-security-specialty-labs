variable "region" {
  description = "Default region"
  type        = string
  default     = "eu-west-1"
}

variable "monthly_budget_usd" {
  description = "Monthly limit USD"
  type        = number
  default     = 10
}

variable "alert_thresholds" {
  description = "Alerts"
  type        = list(number)
  default     = [50, 80, 100]
}

variable "alert_email" {
  description = "Alert email address"
  type        = string
  sensitive   = true
}
