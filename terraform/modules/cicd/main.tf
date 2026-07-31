# 1. Create Docker Repository in Artifact Registry
resource "google_artifact_registry_repository" "repo" {
  location      = var.region
  repository_id = var.repository_id
  description   = "Docker repository for RosarioSIS"
  format        = "DOCKER"
  project       = var.project_id
}

# 2. Service Account for GitHub Actions
resource "google_service_account" "github_deployer" {
  account_id   = var.service_account_id
  display_name = "GitHub Actions Deployer"
  project      = var.project_id
}

# 3. Grant IAM Roles to the Service Account
resource "google_project_iam_member" "artifact_writer" {
  project = var.project_id
  role    = "roles/artifactregistry.writer"
  member  = "serviceAccount:${google_service_account.github_deployer.email}"
}

resource "google_project_iam_member" "run_admin" {
  project = var.project_id
  role    = "roles/run.admin"
  member  = "serviceAccount:${google_service_account.github_deployer.email}"
}

resource "google_project_iam_member" "sa_user" {
  project = var.project_id
  role    = "roles/iam.serviceAccountUser"
  member  = "serviceAccount:${google_service_account.github_deployer.email}"
}
