terraform {
  required_version = ">= 1.5.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "5.16.0"
    }
  }

  # backend "azurerm" {
  #   resource_group_name  = "vk-rg"
  #   storage_account_name = "vk-stg8"
  #   container_name       = "vk-vont"
  #   key                  = "terraform.tfstate"
  # }
}
provider "azurerm" {
  features {}
  subscription_id = "1508d32f-1638-4da7-b968-4668dabf11b0"
}