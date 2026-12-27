variable "project_id" { type = string }
variable "region" {
  type    = string
  default = "europe-west3"
}
variable "network_name" {
  type    = string
  default = "example-app-vpc"
}
variable "enable_cloud_nat" {
  type    = bool
  default = true
}
variable "subnets" {
  type = map(object({
    region        = string
    ip_cidr_range = string
  }))
  default = {
    example-app-subnet = {
      region        = "europe-west3"
      ip_cidr_range = "10.20.0.0/24"
    }
  }
}
