resource "google_container_cluster" "this" {
  project         = var.project_id
  name            = var.name
  location        = var.region
  network         = var.network
  subnetwork      = var.subnetwork
  networking_mode = "VPC_NATIVE"

  ip_allocation_policy {}

  workload_identity_config {
    workload_pool = "${var.project_id}.svc.id.goog"
  }
}

resource "google_container_node_pool" "primary" {
  project            = var.project_id
  name               = "${var.name}-primary"
  cluster            = google_container_cluster.this.name
  location           = var.region
  initial_node_count = 1

  autoscaling {
    min_node_count = 1
    max_node_count = 5
  }

  management {
    auto_repair  = true
    auto_upgrade = true
  }

  node_config {
    machine_type = var.machine_type

    workload_metadata_config {
      mode = "GKE_METADATA"
    }
  }
}
