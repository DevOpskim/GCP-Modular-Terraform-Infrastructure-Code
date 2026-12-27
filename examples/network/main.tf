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

module "network" {
  source           = "../../modules/gcp-network"
  project_id       = var.project_id
  network_name     = var.network_name
  subnets          = var.subnets
  enable_cloud_nat = var.enable_cloud_nat
  nat_region       = var.region
}
