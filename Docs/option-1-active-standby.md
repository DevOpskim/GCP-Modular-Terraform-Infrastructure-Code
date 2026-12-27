# Option 1 — Active–Standby

Two Compute Engine VMs run in separate zones. One serves traffic and the other is maintained as standby. Terraform provisions the topology, snapshots, monitoring, IAM, secrets, and networking. Failover promotion and traffic switching follow an operational runbook.
