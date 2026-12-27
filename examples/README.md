# Module Examples

These examples show how to consume individual modules independently from the complete architecture roots under `options/`.

Each example is intentionally small and expects an existing GCP project, credentials, network values, and billing-enabled APIs.

Available examples:

- `vm/` — one Compute Engine VM
- `network/` — custom VPC, subnet, firewall, and optional NAT
- `gke/` — regional GKE cluster
- `cloud-sql/` — private PostgreSQL Cloud SQL instance
- `load-balancer/` — external HTTPS load balancer connected to instance groups

Run an example with:

```bash
terraform -chdir=examples/vm init
terraform -chdir=examples/vm validate
terraform -chdir=examples/vm plan -var-file=terraform.tfvars
```

Do not apply examples to production directly. Use the option roots for environment deployments.
