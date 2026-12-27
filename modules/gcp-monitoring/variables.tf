variable "project_id" {
  type = string
}
variable "name" {
  type = string
}
variable "host" {
  type = string
}
variable "notification_channels" {
  type    = list(string)
  default = []
}
