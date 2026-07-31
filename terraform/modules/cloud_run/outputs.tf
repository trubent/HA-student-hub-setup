output "url" {
  description = "Cloud Run Application URI"
  value       = google_cloud_run_v2_service.app.uri
}

output "lb_ip_address" {
  description = "Reserved Global External IP Address of GCP Load Balancer"
  value       = google_compute_global_address.lb_ip.address
}
