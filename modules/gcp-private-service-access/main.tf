resource "google_compute_global_address" "this" {
  project       = var.project_id
  name          = var.address_name
  purpose       = "VPC_PEERING"
  address_type  = "INTERNAL"
  network       = var.network
  prefix_length = var.prefix_length
}
resource "google_service_networking_connection" "this" {
  network                 = var.network
  service                 = "servicenetworking.googleapis.com"
  reserved_peering_ranges = [google_compute_global_address.this.name]
}
