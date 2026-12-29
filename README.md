# GCP Terraform Secure VM (CI/CD)

Provisions a Shielded VM (Secure Boot, vTPM and Integrity Monitoring) with no public IP using Terraform, deployed by GitHub Actions. Authentication is keyless: the pipeline uses Workload Identity Federation (OIDC), so no service account keys are stored.