variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "network_id" {
  description = "VPC Network ID for private IP allocation"
  type        = string
}

variable "db_password" {
  description = "Database user password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Database name"
  type        = string
  default     = "rosariosis"
}

variable "db_user" {
  description = "Database user name"
  type        = string
  default     = "rosario"
}

variable "tier" {
  description = "Cloud SQL machine type tier"
  type        = string
  default     = "db-f1-micro"
}
