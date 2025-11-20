# Outputs for Proxmox LXC container

output "container_id" {
  description = "The ID of the created LXC container"
  value       = proxmox_lxc.container.id
}

output "container_hostname" {
  description = "The hostname of the LXC container"
  value       = proxmox_lxc.container.hostname
}

output "container_status" {
  description = "The status of the LXC container"
  value       = proxmox_lxc.container.start ? "running" : "stopped"
}
