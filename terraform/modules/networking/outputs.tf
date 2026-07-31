output "vpc_id" {
  description = "ID of the VPC Network"
  value       = google_compute_network.vpc.id
}

output "vpc_name" {
  description = "Name of the VPC Network"
  value       = google_compute_network.vpc.name
}

output "vpc_self_link" {
  description = "Self link of the VPC Network"
  value       = google_compute_network.vpc.self_link
}

output "connector_id" {
  description = "Serverless VPC Access Connector ID"
  value       = google_vpc_access_connector.connector.id
}

output "private_vpc_connection_id" {
  description = "Service Networking connection ID"
  value       = google_service_networking_connection.private_vpc_connection.id
}
