# Option 2 — Active–Active

Regional managed instance groups serve traffic through an external HTTPS Application Load Balancer. Cloud SQL PostgreSQL provides the shared database and Cloud Storage provides shared file storage. The application must be stateless across instances.
