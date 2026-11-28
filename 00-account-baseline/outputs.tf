output "budget_name" {
  value = aws_budgets_budget.monthly.name
}

output "budget_limit_usd" {
  value = aws_budgets_budget.monthly.limit_amount
}
