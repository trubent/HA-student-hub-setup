variable "zone_id" {
  description = "Cloudflare DNS Zone ID"
  type        = string
}

variable "domain_name" {
  description = "Domain name record (e.g. app or app.example.com)"
  type        = string
}

variable "lb_ip_address" {
  description = "Target external IP address of GCP Load Balancer"
  type        = string
}
