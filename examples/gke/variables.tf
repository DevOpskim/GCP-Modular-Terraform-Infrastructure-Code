variable "project_id" { type = string }
variable "region" {
  type    = string
  default = "europe-west3"
}
variable "name" {
  type    = string
  default = "example-app-gke"
}
variable "network" { type = string }
variable "subnetwork" { type = string }
