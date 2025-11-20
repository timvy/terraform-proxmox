# Main configuration for Proxmox LXC container deployment

resource "proxmox_lxc" "container" {
  target_node  = var.target_node
  hostname     = var.hostname
  ostemplate   = var.ostemplate
  password     = var.root_password
  unprivileged = var.unprivileged

  # Rootfs storage
  rootfs {
    storage = var.rootfs_storage
    size    = var.rootfs_size
  }

  # Resources
  cores  = var.cores
  memory = var.memory
  swap   = var.swap

  # Network configuration
  network {
    name   = var.network_name
    bridge = var.network_bridge
    ip     = var.network_ip
    gw     = var.network_gateway
  }

  # Features
  features {
    nesting = var.features_nesting
  }

  # Start container on boot
  onboot = var.onboot
  start  = var.start
}
