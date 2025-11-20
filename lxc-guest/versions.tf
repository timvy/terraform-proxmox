# Terraform/OpenTofu version and provider configuration

terraform {
  required_version = ">= 1.0"

  required_providers {
    proxmox = {
      source  = "telmate/proxmox"
      version = "~> 2.9"
    }
  }
}

# Provider configuration
# Configure with environment variables or in terraform.tfvars:
# - PM_API_URL
# - PM_USER
# - PM_PASS
provider "proxmox" {
  # Configuration can be provided via environment variables:
  # export PM_API_URL="https://proxmox.example.com:8006/api2/json"
  # export PM_USER="root@pam"
  # export PM_PASS="your-password"
}
