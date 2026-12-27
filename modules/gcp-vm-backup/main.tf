resource "google_compute_resource_policy" "this" {
  project = var.project_id
  name    = var.name
  region  = var.region

  snapshot_schedule_policy {
    schedule {
      daily_schedule {
        days_in_cycle = 1
        start_time    = "03:00"
      }
    }

    retention_policy {
      max_retention_days = var.retention_days
    }
  }
}
