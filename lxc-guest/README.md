# LXC Guest - OpenTofu/Terraform Configuration

This OpenTofu/Terraform project deploys an LXC container on Proxmox VE.

## Prerequisites

- OpenTofu or Terraform installed (>= 1.0)
- Access to a Proxmox VE server
- Proxmox API credentials

## Project Structure

```
lxc-guest/
├── main.tf                    # Main resource definitions
├── variables.tf               # Input variable declarations
├── outputs.tf                 # Output value definitions
├── versions.tf                # Provider and version requirements
├── terraform.tfvars.example   # Example variable values
└── README.md                  # This file
```

## Configuration

1. Copy the example tfvars file:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

2. Edit `terraform.tfvars` with your Proxmox details:
   - Update `target_node` with your Proxmox node name
   - Set the `hostname` for your container
   - Configure `ostemplate` path to your template
   - Set a secure `root_password`

3. Configure Proxmox provider credentials via environment variables:
   ```bash
   export PM_API_URL="https://proxmox.example.com:8006/api2/json"
   export PM_USER="root@pam"
   export PM_PASS="your-password"
   ```

## Usage

Initialize the project:
```bash
tofu init
# or
terraform init
```

Plan the deployment:
```bash
tofu plan
# or
terraform plan
```

Apply the configuration:
```bash
tofu apply
# or
terraform apply
```

Destroy the resources:
```bash
tofu destroy
# or
terraform destroy
```

## Variables

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|----------|
| target_node | Proxmox node name | string | - | yes |
| hostname | Container hostname | string | - | yes |
| ostemplate | OS template path | string | - | yes |
| root_password | Root password | string | - | yes |
| unprivileged | Create unprivileged container | bool | true | no |
| rootfs_storage | Rootfs storage location | string | "local-lvm" | no |
| rootfs_size | Rootfs size | string | "8G" | no |
| cores | CPU cores | number | 1 | no |
| memory | Memory in MB | number | 512 | no |
| swap | Swap in MB | number | 512 | no |
| network_name | Network interface name | string | "eth0" | no |
| network_bridge | Network bridge | string | "vmbr0" | no |
| network_ip | IP configuration | string | "dhcp" | no |
| network_gateway | Gateway IP | string | "" | no |
| features_nesting | Enable nesting | bool | false | no |
| onboot | Start on boot | bool | true | no |
| start | Start after creation | bool | true | no |

## Outputs

| Name | Description |
|------|-------------|
| container_id | LXC container ID |
| container_hostname | Container hostname |
| container_status | Container status |

## Notes

- The `terraform.tfvars` file is gitignored to prevent committing sensitive data
- Sensitive variables like passwords should be managed securely
- Make sure the OS template exists on your Proxmox server before applying
