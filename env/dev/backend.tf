terraform {
  backend "azurerm" {
    resource_group_name  = "rg001-dev"           # Existing resource group
    storage_account_name = "stg8983w894widev1"   # Existing storage account
    container_name       = "azzu1"             # Blob container for state
    key                  = "dev.terraform.tfstate" 
  }
}