variable "project_id" {
  type = string
}
variable "secret_ids" {
  type    = set(string)
  default = []
}
variable "accessor_service_accounts" {
  type    = set(string)
  default = []
}
