resource "google_secret_manager_secret" "this" {
  for_each  = var.secret_ids
  project   = var.project_id
  secret_id = each.value

  replication {
    auto {}
  }
}

resource "google_secret_manager_secret_iam_member" "this" {
  for_each = {
    for p in flatten([
      for s in var.secret_ids : [
        for a in var.accessor_service_accounts : {
          key     = "${s}|${a}"
          secret  = s
          account = a
        }
      ]
    ]) : p.key => p
  }

  project   = var.project_id
  secret_id = google_secret_manager_secret.this[each.value.secret].secret_id
  role      = "roles/secretmanager.secretAccessor"
  member    = "serviceAccount:${each.value.account}"
}
