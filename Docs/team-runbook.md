# Terraform Team Runbook

Install Terraform >= 1.5 and Google Cloud CLI. Authenticate with `gcloud auth application-default login`, configure the target project, copy the relevant `terraform.tfvars.example`, and replace the GCS backend placeholder before `terraform init`.

For every root:

```bash
terraform init
terraform fmt -check
terraform validate
terraform plan -out=tfplan
terraform show tfplan
terraform apply tfplan
```

Use separate state prefixes for every option and environment. Never commit state, credentials, real tfvars, or secret values.

## Terraform state

Terraform state is stored remotely in a Google Cloud Storage bucket. The bucket is created once with the `modules/gcp-terraform-bootstrap` module and should have versioning, uniform bucket-level access, public access prevention, restricted IAM, and audit logging.

Each root has its own GCS backend prefix. For Option 1:

```text
gs://YOUR_STATE_BUCKET/example-app/option-1-active-standby/dev
gs://YOUR_STATE_BUCKET/example-app/option-1-active-standby/prod
```

The backend files contain a placeholder:

```hcl
terraform {
  backend "gcs" {
    bucket = "REPLACE_WITH_STATE_BUCKET"
    prefix = "example-app/option-1-active-standby/dev"
  }
}
```

Replace only the bucket name. Keep the Dev and Prod prefixes separate. Never use the same state prefix for two environments or architecture options.

After updating a backend, initialize the root:

```bash
terraform init
```

If an existing local state file must be moved to the GCS backend, use the migration prompt:

```bash
terraform init -migrate-state
```

Verify the remote state is available:

```bash
terraform state list
```

Do not commit or manually edit `terraform.tfstate`. The repository ignores `.terraform/`, `*.tfstate`, and `*.tfstate.*`. Do not run `terraform force-unlock` or state migration during an incident without confirming the lock and coordinating with the other operators.
