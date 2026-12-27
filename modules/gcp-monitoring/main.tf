resource "google_monitoring_uptime_check_config" "this" {
  project      = var.project_id
  display_name = "${var.name}-uptime"

  http_check {
    path    = "/health"
    port    = 443
    use_ssl = true
  }

  monitored_resource {
    type = "uptime_url"
    labels = {
      host = var.host
    }
  }
}

resource "google_monitoring_alert_policy" "this" {
  project               = var.project_id
  display_name          = "${var.name}-uptime-alert"
  combiner              = "OR"
  notification_channels = var.notification_channels

  conditions {
    display_name = "Uptime failure"

    condition_uptime_check {
      uptime_check_id = google_monitoring_uptime_check_config.this.uptime_check_id
      duration        = "300s"
    }
  }
}
