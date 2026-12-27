# ExampleApp Architecture Overview

## Goal

Provide reusable Google Cloud infrastructure for a staged application migration. Each option is isolated at the Terraform root and state level while sharing tested modules.

## Shared foundation

```text
Terraform state in GCS
          |
          v
VPC → subnets → firewall → optional Cloud NAT
          |
          +→ private service access → Cloud SQL PostgreSQL
          +→ VM, managed instance group, or GKE workloads
          +→ Monitoring, Secret Manager, and backup policies
```

## Option 1 — Active–Standby

One VM serves production traffic and a second VM is maintained in another zone. VM snapshots, monitoring, IAM, and recovery procedures reduce recovery time. Promotion and traffic switching remain controlled operational actions.

## Option 2 — Active–Active

A regional managed instance group runs multiple application instances behind an external HTTPS Application Load Balancer. Cloud SQL PostgreSQL is the shared database and Cloud Storage is the shared file layer. The application must be stateless across instances.

## Option 3 — GKE

A regional GKE cluster provides orchestration, autoscaling, workload identity, and deployment automation. This option adds platform complexity and should be adopted when release frequency or workload scale justifies it.

## Design principles

- Reuse modules; isolate state.
- Keep environment values outside module code.
- Prefer managed GCP services for production data and recovery.
- Keep secret values out of Terraform source and state where possible.
- Treat failover as an operational workflow, not an ad-hoc state edit.
