variable "project_id" {
  type = string
}

variable "name" {
  type = string
}

variable "zone" {
  type = string
}

variable "network" {
  type = string
}

variable "subnetwork" {
  type = string
}

variable "machine_type" {
  type    = string
  default = "e2-standard-2"
}
variable "image" {
  type    = string
  default = "projects/debian-cloud/global/images/family/debian-12"
}
variable "assign_public_ip" {
  type    = bool
  default = false
}
variable "boot_disk_size_gb" {
  type    = number
  default = 30
}
variable "boot_disk_type" {
  type    = string
  default = "pd-balanced"
}
variable "tags" {
  type    = set(string)
  default = []
}
variable "labels" {
  type    = map(string)
  default = {}
}
variable "startup_script" {
  type    = string
  default = null
}
variable "service_account_email" {
  type    = string
  default = null
}
variable "boot_disk_resource_policies" {
  type    = list(string)
  default = []
}
