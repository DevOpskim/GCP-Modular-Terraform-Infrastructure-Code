variable "project_id" {
  type = string
}
variable "region" {
  type    = string
  default = "europe-west3"
}
variable "zone" {
  type    = string
  default = "europe-west3-a"
}
variable "subnetwork" {
  type = string
}
variable "subnets" {
  type = map(object({
    region        = string
    ip_cidr_range = string
  }))
}
