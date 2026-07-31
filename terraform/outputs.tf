output "app_url" {
  description = "Cloud Run Direct Application URL"
  value       = module.cloud_run.url
}

output "lb_ip_address" {
  description = "GCP External Load Balancer Public IP Address"
  value       = module.cloud_run.lb_ip_address
}

output "cloudflare_hostname" {
  description = "Cloudflare Proxied Domain Hostname"
  value       = module.cloudflare.hostname
}

output "db_instance_name" {
  description = "Cloud SQL Instance Name"
  value       = module.database.instance_name
}

output "artifact_repository_url" {
  description = "Artifact Registry Docker Repository URL for GitHub Actions"
  value       = module.cicd.repository_url
}

output "github_deployer_sa_email" {
  description = "GitHub Actions Service Account Email"
  value       = module.cicd.service_account_email
}
