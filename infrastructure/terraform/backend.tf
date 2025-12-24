variable "environment" {}
terraform {
  backend "azurerm" {
    resource_group_name  = "rg-bootstrap-IAC7STAR"
    storage_account_name = "sgbootsrapiac7star"
    container_name       = "tfstate-app1-dev"
    key                  = "app1-dev-${var.environment}.tfstate"
  }
}
