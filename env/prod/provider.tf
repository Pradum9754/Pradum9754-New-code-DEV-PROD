terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "4.41.0"
    }
  }
}

provider "azurerm" {

  subscription_id = "fb322e0a-ada8-4a44-a8eb-255c9a3f992b"
  features {
    resource_group {
      prevent_deletion_if_contains_resources = false
    }
  }

}