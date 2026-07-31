variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "repository_id" {
  description = "Artifact Registry Docker repository ID"
  type        = string
  default     = "rosariosis-repo"
}

variable "service_account_id" {
  description = "GitHub Actions deployer service account ID"
  type        = string
  default     = "github-deployer"
}
