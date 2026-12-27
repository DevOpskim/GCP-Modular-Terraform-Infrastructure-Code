variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "region" {
  type = string
}
variable "zones" {
  type = list(string)
}
variable "instance_template" {
  type = string
}
variable "target_size" {
  type    = number
  default = 2
}
variable "min_replicas" {
  type    = number
  default = 2
}
variable "max_replicas" {
  type    = number
  default = 6
}
variable "health_check" {
  type    = string
  default = null
}
