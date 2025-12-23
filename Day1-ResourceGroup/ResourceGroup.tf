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

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  subscription_id = "af79e505-4dc2-4460-89d6-df1ab2a0131a" # Add your actual subscription ID here
}

# Create Resource Group
resource "azurerm_resource_group" "tformResourceGroup1" {
  location = "canadacentral"
  name     = "FK-RG-DAY1"
  tags = {
    environment       = "Dev"
    resourceGroupType = "FK"
  }
}

# az login --use-device-code

# Terraform is an infrastructure-as-code tool.

# Initialize Terraform (downloads providers & sets backend)
# terraform init

# Check Terraform file syntax and configuration
# terraform validate

# Format Terraform files
# terraform fmt

# Show execution plan (preview changes)
# terraform plan

# Apply changes (creates/updates infrastructure)
# terraform apply

# Destroy all managed infrastructure
# terraform destroy

# 

# Save execution plan to a file
# terraform plan -out=tfplan

# Apply using saved plan file
# terraform apply tfplan

# Apply without confirmation (CI/CD usage)
# terraform apply -auto-approve

# Format Terraform files recursively
# terraform fmt -recursive

# Show current Terraform state
# terraform show

# List resources in state
# terraform state list

# Destroy without confirmation
# terraform destroy -auto-approve
