terraform {
  backend "azurerm" {
    resource_group_name  = "rg-alz-tfstate-uksouth"
    storage_account_name = "stalztf89ufc8"
    container_name       = "tfstate"
    key                  = "bootstrap.tfstate"
    use_azuread_auth     = true
  }
}