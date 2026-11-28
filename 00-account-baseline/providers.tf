provider "aws" {
  region = var.region

  default_tags {
    tags = {
      Project   = "aws-security-specialty-labs"
      Lab       = "00-account-baseline"
      ManagedBy = "terraform"
    }
  }
}
