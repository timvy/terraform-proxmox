# Variables for Proxmox LXC container configuration

variable "target_node" {
  description = "Name of the Proxmox node to deploy the container on"
  type        = string
}

variable "hostname" {
  description = "Hostname for the LXC container"
  type        = string
}

variable "ostemplate" {
  description = "OS template to use for the container"
  type        = string
}

variable "root_password" {
  description = "Root password for the container"
  type        = string
  sensitive   = true
}

variable "unprivileged" {
  description = "Whether to create an unprivileged container"
  type        = bool
  default     = true
}

variable "rootfs_storage" {
  description = "Storage location for the container rootfs"
  type        = string
  default     = "local-lvm"
}

variable "rootfs_size" {
  description = "Size of the container rootfs"
  type        = string
  default     = "8G"
}

variable "cores" {
  description = "Number of CPU cores"
  type        = number
  default     = 1
}

variable "memory" {
  description = "Amount of memory in MB"
  type        = number
  default     = 512
}

variable "swap" {
  description = "Amount of swap in MB"
  type        = number
  default     = 512
}

variable "network_name" {
  description = "Network interface name"
  type        = string
  default     = "eth0"
}

variable "network_bridge" {
  description = "Network bridge to attach to"
  type        = string
  default     = "vmbr0"
}

variable "network_ip" {
  description = "IP address configuration (e.g., dhcp or 192.168.1.100/24)"
  type        = string
  default     = "dhcp"
}

variable "network_gateway" {
  description = "Network gateway IP address"
  type        = string
  default     = ""
}

variable "features_nesting" {
  description = "Enable nesting feature"
  type        = bool
  default     = false
}

variable "onboot" {
  description = "Start container on boot"
  type        = bool
  default     = true
}

variable "start" {
  description = "Start container after creation"
  type        = bool
  default     = true
}
