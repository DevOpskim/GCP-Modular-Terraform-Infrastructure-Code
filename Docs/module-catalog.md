# Terraform Module Catalog

| Module | Responsibility | Used by |
|---|---|---|
| `gcp-network` | Custom VPC, subnetworks, firewall rules, optional NAT | All options |
| `gcp-vm` | Standalone Compute Engine VM | Option 1 |
| `gcp-vm-backup` | Scheduled persistent-disk snapshots | Option 1 |
| `gcp-instance-template` | Reusable VM definition | Option 2 |
| `gcp-managed-instance-group` | Regional instances, healing, autoscaling | Option 2 |
| `gcp-application-load-balancer` | External HTTPS traffic distribution | Option 2 |
| `cloud-sql-postgres` | Regional HA PostgreSQL | Options 2 and 3 |
| `gcp-private-service-access` | Private connectivity to Google-managed services | Options 2 and 3 |
| `gcp-secrets` | Secret containers and accessor IAM | All options |
| `gcp-monitoring` | Uptime checks and alert policies | All options |
| `gke-cluster` | Regional GKE cluster and node pool | Option 3 |
| `gcp-terraform-bootstrap` | Versioned GCS state bucket | Bootstrap |

Each module should expose a small input surface, avoid embedding environment values, and publish only outputs needed by composition roots.
