terraform {
  required_providers {
    cloudflare = {
      source  = "cloudflare/cloudflare"
      version = "~> 4.0"
    }
  }
}

resource "cloudflare_record" "app" {
  zone_id = var.zone_id
  name    = var.domain_name
  content = var.lb_ip_address
  type    = "A"
  proxied = true # Enables Orange Cloud (CDN, WAF, DDoS protection)
  ttl     = 1    # Auto TTL when proxied
}
