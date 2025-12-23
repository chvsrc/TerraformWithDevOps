# Terraform Settings Block
terraform {
  required_version = ">= 1.0.0"
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 2.0" # Optional but recommended in production
    }
  }
}

# terraform {
#   backend "azurerm" {
#     resource_group_name  = "FK-RG-DAY2"
#     storage_account_name = "fkteraformstorageacc148"
#     container_name       = "fk-teraform-storage-container"
#     key                  = "prod.terraform.tfstate"
#   }
# }

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  subscription_id = "af79e505-4dc2-4460-89d6-df1ab2a0131a" # Add your actual subscription ID here
}
