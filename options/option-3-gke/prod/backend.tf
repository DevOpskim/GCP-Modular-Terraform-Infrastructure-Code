terraform {
  backend "gcs" {
    bucket = "REPLACE_WITH_STATE_BUCKET"
    prefix = "example-app/option-3-gke/prod"
  }
}
