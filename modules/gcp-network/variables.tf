variable "project_id" { type = string }
variable "network_name" { type = string }
variable "subnets" {
  type = map(object({
    region                   = string
    ip_cidr_range            = string
    private_ip_google_access = optional(bool, true)
    secondary_ip_ranges      = optional(map(string), {})
  }))
}
variable "firewall_rules" {
  type = map(object({
    source_ranges = optional(list(string), [])
    target_tags   = optional(list(string), [])
    allow = list(object({
      protocol = string
      ports    = optional(list(string), [])
    }))
  }))
  default = {}
}
variable "enable_cloud_nat" {
  type    = bool
  default = false
}
variable "nat_region" {
  type    = string
  default = null
}
