variable "project_id" {
  type = string
}

variable "region" {
  type    = string
  default = "europe-west3"
}

variable "name" {
  type    = string
  default = "example-app-vm"
}

variable "zone" {
  type    = string
  default = "europe-west3-a"
}

variable "network" {
  type = string
}

variable "subnetwork" {
  type = string
}

variable "assign_public_ip" {
  type    = bool
  default = false
}
