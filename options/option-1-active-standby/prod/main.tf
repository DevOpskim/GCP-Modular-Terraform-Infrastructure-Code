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
  source           = "../../../modules/gcp-network"
  project_id       = var.project_id
  network_name     = "example-app-prod-vpc"
  subnets          = var.subnets
  enable_cloud_nat = true
  nat_region       = var.region
}

module "active" {
  source     = "../../../modules/gcp-vm"
  project_id = var.project_id
  name       = "example-app-prod-active"
  zone       = var.active_zone
  network    = module.network.network_name
  subnetwork = var.subnetwork
}

module "standby" {
  source     = "../../../modules/gcp-vm"
  project_id = var.project_id
  name       = "example-app-prod-standby"
  zone       = var.standby_zone
  network    = module.network.network_name
  subnetwork = var.subnetwork
}
