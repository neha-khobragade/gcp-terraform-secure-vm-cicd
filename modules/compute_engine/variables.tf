variable "project_id" {
  description = "Google Cloud project ID."
  type        = string
}

variable "region" {
  description = "Region for the provider."
  type        = string
}

variable "zone" {
  description = "Zone for the VM."
  type        = string
}

variable "vm_name" {
  description = "Name of the VM."
  type        = string
}

variable "machine_type" {
  description = "Machine type."
  type        = string
}

variable "image" {
  description = "Boot image (must support UEFI)."
  type        = string
}

variable "disk_size_gb" {
  description = "Boot disk size in GB."
  type        = number
}

variable "subnetwork" {
  description = "Subnet name (or self link) for the VM."
  type        = string
}

variable "network_tags" {
  description = "Network tags used by firewall rules."
  type        = list(string)
}

variable "service_account_id" {
  description = "Account ID of the VM service account."
  type        = string
}

variable "app_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "owner" {
  type = string
}

variable "cost_centre" {
  type = string
}