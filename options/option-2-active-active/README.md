# Option 2 — Active–Active

The `dev` and `prod` roots compose a VPC, instance template, regional managed instance group, and— in production—an external HTTPS load balancer. Cloud SQL and shared storage are separate managed dependencies and require application integration.
