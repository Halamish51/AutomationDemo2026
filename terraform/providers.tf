terraform {
  required_version = ">= 1.8, < 2.0"

  required_providers {
    fabric = {
      source  = "microsoft/fabric"
      version = "1.7.0"
    }
  }
}

# Configure the Microsoft Fabric Provider
# Uses Azure CLI authentication by default (run `az login` first)
provider "fabric" {
  preview = true
}
