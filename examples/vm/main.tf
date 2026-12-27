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

module "vm" {
  source           = "../../modules/gcp-vm"
  project_id       = var.project_id
  name             = var.name
  zone             = var.zone
  network          = var.network
  subnetwork       = var.subnetwork
  assign_public_ip = var.assign_public_ip
}
