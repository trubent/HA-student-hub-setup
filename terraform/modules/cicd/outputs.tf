output "repository_name" {
  description = "Artifact Registry Repository Name"
  value       = google_artifact_registry_repository.repo.name
}

output "repository_url" {
  description = "Artifact Registry Docker Repository URL"
  value       = "${var.region}-docker.pkg.dev/${var.project_id}/${google_artifact_registry_repository.repo.repository_id}"
}

output "service_account_email" {
  description = "GitHub Actions Deployer Service Account Email"
  value       = google_service_account.github_deployer.email
}


