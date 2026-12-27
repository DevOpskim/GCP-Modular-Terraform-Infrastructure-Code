variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "region" {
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
  default = "e2-standard-4"
}
