terraform {
  backend "gcs" {
    bucket = "REPLACE_WITH_STATE_BUCKET"
    prefix = "example-app/option-2-active-active/prod"
  }
}
