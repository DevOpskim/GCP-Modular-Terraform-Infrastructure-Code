resource "google_compute_instance_template" "this" {
  project                 = var.project_id
  name_prefix             = "${var.name}-"
  machine_type            = var.machine_type
  tags                    = var.tags
  metadata_startup_script = var.startup_script

  disk {
    boot         = true
    auto_delete  = true
    source_image = var.image
  }

  network_interface {
    network    = var.network
    subnetwork = var.subnetwork
  }
}
