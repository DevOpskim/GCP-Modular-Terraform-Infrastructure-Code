# Infrastructure Migration Story

## From a single VPS to a resilient cloud platform

The project began with a small application running on a single VPS. It was simple to operate, but the design had a clear weakness: the application, data, recovery process, and administrative access were all closely tied to one machine.

A server failure could become a service outage. Recovery depended on manual intervention, backup confidence was limited, and infrastructure changes were difficult to reproduce consistently.

The migration was designed as a controlled progression rather than a single jump to a complex platform.

## Stage 1 — establish recovery with Active–Standby

The first step was to move the workload to Google Cloud and create a repeatable foundation:

- A custom VPC and subnetworks
- Restricted firewall rules and private networking
- An active Compute Engine VM
- A standby VM in another zone
- Scheduled disk snapshots
- Monitoring and health checks
- Secret Manager and dedicated IAM access
- A documented recovery procedure

This stage reduced dependence on one physical server while keeping the application deployment model familiar. The standby system could be promoted during an incident, and the failed VM could be rebuilt from Terraform and known-good backups.

## Stage 2 — remove the single-VM traffic dependency

The next step was Active–Active infrastructure. Two application instances run simultaneously behind an external HTTPS Application Load Balancer.

```text
Users
  |
  v
External HTTPS Load Balancer
  |
  +--> Application instance 1
  +--> Application instance 2
              |
              v
      Managed PostgreSQL
```

The application instances are represented by an instance template and a regional managed instance group. Unhealthy instances can be recreated automatically, and traffic can continue through healthy backends.

The application also needs to become multi-instance compatible:

- SQLite must be replaced with managed PostgreSQL.
- Sessions must not depend on one VM's local filesystem.
- Uploaded files must use shared durable storage.
- Background jobs must prevent duplicate execution.
- Configuration and secrets must be externalized.

This stage improves availability and operational consistency without immediately introducing Kubernetes.

## Stage 3 — evolve toward Kubernetes

Kubernetes/GKE is the planned next platform stage, not the starting point. Once the application is stateless, containerized, observable, and backed by managed data services, it can move to a regional GKE cluster.

GKE would add:

- Declarative application deployments
- Pod-level recovery
- Horizontal autoscaling
- Workload Identity
- Kubernetes RBAC and network policies
- A foundation for CI/CD and GitOps

The platform decision is intentionally delayed until the operational benefits justify the additional complexity. The application is prepared for Kubernetes through the Active–Active stage, so the later migration is evolutionary instead of disruptive.

## Why this progression works

Each stage solves a specific risk:

| Stage | Primary problem solved |
|---|---|
| Single VPS | Low operational complexity, but high single-server risk |
| Active–Standby | Recoverability and reduced outage duration |
| Active–Active | Continuous service through instance failure and safer scaling |
| Kubernetes/GKE | Platform automation, deployment velocity, and elastic orchestration |

The result is a reusable infrastructure codebase that supports immediate reliability improvements while preserving a credible path to a modern container platform.
