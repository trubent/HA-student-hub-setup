variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "db_connection" {
  description = "Cloud SQL connection name"
  type        = string
}

variable "db_host" {
  description = "Database Host IP or socket path"
  type        = string
}

variable "db_user" {
  description = "Database User"
  type        = string
  default     = "rosario"
}

variable "db_password" {
  description = "Database Password"
  type        = string
  sensitive   = true
}

variable "db_name" {
  description = "Database Name"
  type        = string
  default     = "rosariosis"
}

variable "vpc_connector" {
  description = "VPC Access Connector ID"
  type        = string
}

variable "image" {
  description = "Container image"
  type        = string
  default     = "rosariosis/rosariosis:master"
}
