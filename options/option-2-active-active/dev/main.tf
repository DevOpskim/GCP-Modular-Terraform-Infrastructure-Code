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
  source       = "../../../modules/gcp-network"
  project_id   = var.project_id
  network_name = "example-app-active-active-dev-vpc"
  subnets      = var.subnets
}

module "template" {
  source         = "../../../modules/gcp-instance-template"
  project_id     = var.project_id
  name           = "example-app-dev-template"
  network        = module.network.network_name
  subnetwork     = var.subnetwork
  tags           = ["example-app", "active-active"]
  startup_script = var.startup_script
}

module "mig" {
  source            = "../../../modules/gcp-managed-instance-group"
  project_id        = var.project_id
  name              = "example-app-dev-mig"
  region            = var.region
  zones             = var.zones
  instance_template = module.template.self_link
  target_size       = 2
  min_replicas      = 2
  max_replicas      = 4
}
