variable "project_id" {
  type = string
}
variable "name" {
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
variable "network" {
  type = string
}
variable "subnetwork" {
  type = string
}
variable "tags" {
  type    = set(string)
  default = []
}
variable "startup_script" {
  type    = string
  default = null
}
