output "hostname" {
  description = "Cloudflare proxied DNS hostname"
  value       = cloudflare_record.app.hostname
}
