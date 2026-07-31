variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "credentials_file" {
  description = "Path to GCP Service Account JSON key file (optional, leave null to use gcloud ADC)"
  type        = string
  default     = null
}

variable "db_password" {
  description = "Database root password"
  type        = string
  sensitive   = true
}

variable "db_user" {
  description = "Database username"
  type        = string
  default     = "rosario"
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "rosariosis"
}

variable "image" {
  description = "Cloud Run container image"
  type        = string
  default     = "rosariosis/rosariosis:master"
}

# Cloudflare variables
variable "cloudflare_api_token" {
  description = "Cloudflare API Token with DNS edit permissions"
  type        = string
  sensitive   = true
}

variable "cloudflare_zone_id" {
  description = "Cloudflare DNS Zone ID"
  type        = string
}

variable "domain_name" {
  description = "Domain name record for Cloudflare (e.g. app or app.example.com)"
  type        = string
}
