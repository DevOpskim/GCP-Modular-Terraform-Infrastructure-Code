# ExampleApp Modular Terraform Infrastructure

Production-oriented Google Cloud infrastructure patterns for a resilient application migration. The repository demonstrates reusable Terraform modules, environment isolation, disaster recovery planning, and a staged path from virtual machines to Kubernetes.

## The migration story

The infrastructure evolved from a single VPS toward a resilient cloud platform in deliberate stages. First, the workload moved to Google Cloud with Active–Standby recovery. Next, the application was prepared for two simultaneously active instances behind an external load balancer, using managed PostgreSQL and shared storage. The long-term direction is regional Kubernetes/GKE once the application is stateless, containerized, and ready for orchestration.

This progression improves reliability first, then availability, and finally platform automation—without forcing Kubernetes complexity before the application and operating model are ready.

## Architecture options

- `options/option-1-active-standby` — two VM Active–Standby DR
- `options/option-2-active-active` — managed instance groups and external load balancing
- `options/option-3-gke` — Kubernetes/GKE foundation

Reusable modules live under `modules/`. Deployments use separate `dev` and `prod` roots and independent Terraform state prefixes.

```mermaid
flowchart LR
  M[Reusable Terraform modules] --> O1[Option 1\nActive–Standby]
  M --> O2[Option 2\nActive–Active]
  M --> O3[Option 3\nRegional GKE]
  O1 --> D[Dev and Prod state]
  O2 --> D
  O3 --> D
```

## Repository structure

```text
Docs/       Architecture, DR, operations, and design decisions
modules/    Reusable GCP Terraform modules
options/    Independent architecture and environment roots
```

## Implementation status

| Area | Status |
|---|---|
| Shared networking and VM foundation | Implemented and validated |
| Option 1 Dev/Prod roots | Implemented and validated |
| Remote-state design | Documented; bucket must be created/configured per project |
| Cloud SQL, secrets, monitoring, and backups | Reusable modules implemented; project-specific integration required |
| Option 2 compute and load-balancing modules | Implemented as reusable building blocks |
| Option 2 Dev/Prod roots | Planned integration |
| Option 3 GKE module | Implemented as reusable building block |
| Option 3 Dev/Prod roots | Planned integration |
| Real GCP deployment | Not performed in this repository |

The status is intentionally explicit: reusable Terraform code is not the same as a completed deployment. A real project still needs credentials, approved values, a Terraform state bucket, application configuration, and a reviewed plan.

## Naming

This copy uses neutral identifiers:

- Company/application: `ExampleApp`
- Terraform resource prefix: `example-app`
- Repository: `Modular-Terraform-Infrastructure-Code`

## Workflow

```bash
terraform -chdir=options/option-1-active-standby/dev init
terraform -chdir=options/option-1-active-standby/dev validate
terraform -chdir=options/option-1-active-standby/dev plan
```

Review `Docs/team-runbook.md` before applying infrastructure.

## Validation status

Terraform configuration has been formatted and validated. Deployment to a live GCP project requires project-specific credentials, variables, quotas, and an approved plan.


## Quality checks

Every pull request runs Terraform formatting and validation through GitHub Actions. The workflow validates all standalone examples and every Dev/Prod architecture root without accessing a real GCP project or applying resources.

## Documentation map

- [Documentation index](Docs/README.md)
- [Migration story](Docs/migration-story.md)
- [Option 1 — Active–Standby](Docs/option-1-active-standby.md)
- [Option 2 — Active–Active](Docs/option-2-active-active.md)
- [Option 3 — GKE](Docs/option-3-gke.md)
- [Team runbook](Docs/team-runbook.md)
