variable "project_id" {
  description = "GCP Project ID"
  type        = string
}

variable "region" {
  description = "GCP Region"
  type        = string
  default     = "us-central1"
}

variable "vpc_name" {
  description = "VPC Network name"
  type        = string
  default     = "rosariosis-vpc"
}

variable "connector_cidr" {
  description = "CIDR range for Serverless VPC Access Connector (/28)"
  type        = string
  default     = "10.8.0.0/28"
}
