variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "region" {
  type = string
}
variable "private_network" {
  type    = string
  default = null
}
variable "tier" {
  type    = string
  default = "db-custom-2-7680"
}
variable "database_version" {
  type    = string
  default = "POSTGRES_16"
}
variable "deletion_protection" {
  type    = bool
  default = true
}
