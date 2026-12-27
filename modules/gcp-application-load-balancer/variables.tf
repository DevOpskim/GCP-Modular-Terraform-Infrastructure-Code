variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "backend_instance_groups" {
  type = set(string)
}
variable "ssl_certificate" {
  type = string
}
variable "backend_port_name" {
  type    = string
  default = "http"
}
variable "health_check_port" {
  type    = number
  default = 8080
}
variable "health_check_path" {
  type    = string
  default = "/health"
}
