terraform {
  required_version = ">= 1.5.0"
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 6.0, < 8.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
}

module "gke" {
  source     = "../../modules/gke-cluster"
  project_id = var.project_id
  name       = var.name
  region     = var.region
  network    = var.network
  subnetwork = var.subnetwork
}
