# AWS Security Specialty – Hands-on Terraform Labs

Hands-on labs built while preparing for the **AWS Certified Security – Specialty** exam.
Each lab is a self-contained Terraform root module with its own state, cost estimate and exam notes.

## Principles
- **No long-lived credentials** – access via IAM Identity Center (SSO) and short-lived STS credentials
- **Cost-aware** – every lab has a cost estimate; labs are destroyed after use
- **Secure by default** – no state or real variables in git, tagged resources, least privilege

## Labs
| # | Lab | Topics | Cost |
|---|-----|--------|------|
| 00 | [Account baseline](00-account-baseline/) | AWS Budgets, cost alerts (actual + forecasted) | Free |

## Prerequisites
- Terraform >= 1.10, AWS provider ~> 6.0
- AWS CLI v2 with an SSO profile (`aws configure sso --use-device-code`)

## Usage
```bash
cd 00-account-baseline
cp terraform.tfvars.example terraform.tfvars   # fill in your values
terraform init && terraform plan -out=tfplan && terraform apply tfplan
```
