variable "project_id" { type = string }
variable "region" {
  type    = string
  default = "europe-west3"
}
variable "zones" {
  type    = list(string)
  default = ["europe-west3-a", "europe-west3-b"]
}
variable "subnetwork" { type = string }
variable "ssl_certificate" { type = string }
variable "startup_script" {
  type    = string
  default = null
}
variable "subnets" {
  type = map(object({
    region        = string
    ip_cidr_range = string
  }))
}
