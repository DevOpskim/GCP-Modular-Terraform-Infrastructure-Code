variable "project_id" {
  type = string
}
variable "network" {
  type = string
}
variable "address_name" {
  type    = string
  default = "example-app-google-managed-services"
}
variable "prefix_length" {
  type    = number
  default = 16
}
