resource "google_compute_region_instance_group_manager" "this" {
  project                   = var.project_id
  name                      = var.name
  region                    = var.region
  distribution_policy_zones = var.zones
  base_instance_name        = var.name

  version {
    instance_template = var.instance_template
  }

  target_size = var.target_size

  dynamic "auto_healing_policies" {
    for_each = var.health_check == null ? [] : [var.health_check]
    content {
      health_check      = auto_healing_policies.value
      initial_delay_sec = 300
    }
  }
}

resource "google_compute_region_autoscaler" "this" {
  project = var.project_id
  name    = "${var.name}-autoscaler"
  region  = var.region
  target  = google_compute_region_instance_group_manager.this.id

  autoscaling_policy {
    min_replicas = var.min_replicas
    max_replicas = var.max_replicas

    cpu_utilization {
      target = 0.6
    }
  }
}
