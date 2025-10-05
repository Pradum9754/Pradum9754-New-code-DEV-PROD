terraform {
  backend "azurerm" {
    resource_group_name  = "rg002-prod"           # Existing resource group
    storage_account_name = "stg8983w894prod1"   # Existing storage account
    container_name       = "azzu2"             # Blob container for state
    key                  = "prod.terraform.tfstate" 
  }
}