resource "google_cloud_run_v2_service" "app" {
  name     = "rosariosis-app"
  location = var.region
  project  = var.project_id
  ingress  = "INGRESS_TRAFFIC_ALL"

  template {
    containers {
      image = var.image

      ports {
        container_port = 80
      }

      env {
        name  = "PGHOST"
        value = var.db_host
      }
      env {
        name  = "PGUSER"
        value = var.db_user
      }
      env {
        name  = "PGPASSWORD"
        value = var.db_password
      }
      env {
        name  = "PGDATABASE"
        value = var.db_name
      }
      env {
        name  = "ROSARIOSIS_YEAR"
        value = "2026"
      }

      volume_mounts {
        name       = "cloudsql"
        mount_path = "/cloudsql"
      }
    }

    vpc_access {
      connector = var.vpc_connector
      egress    = "ALL_TRAFFIC"
    }

    volumes {
      name = "cloudsql"
      cloud_sql_instance {
        instances = [var.db_connection]
      }
    }
  }
}

resource "google_cloud_run_v2_service_iam_member" "public_access" {
  project  = google_cloud_run_v2_service.app.project
  location = google_cloud_run_v2_service.app.location
  name     = google_cloud_run_v2_service.app.name
  role     = "roles/run.invoker"
  member   = "allUsers"
}

# --- GCP External Load Balancer (Serverless NEG) ---

resource "google_compute_region_network_endpoint_group" "serverless_neg" {
  name                  = "rosariosis-serverless-neg"
  project               = var.project_id
  region                = var.region
  network_endpoint_type = "SERVERLESS"

  cloud_run {
    service = google_cloud_run_v2_service.app.name
  }
}

resource "google_compute_backend_service" "lb_backend" {
  name                  = "rosariosis-lb-backend"
  project               = var.project_id
  protocol              = "HTTP"
  port_name             = "http"
  load_balancing_scheme = "EXTERNAL_MANAGED"

  backend {
    group = google_compute_region_network_endpoint_group.serverless_neg.id
  }
}

resource "google_compute_url_map" "url_map" {
  name            = "rosariosis-url-map"
  project         = var.project_id
  default_service = google_compute_backend_service.lb_backend.id
}

resource "google_compute_target_http_proxy" "http_proxy" {
  name    = "rosariosis-http-proxy"
  project = var.project_id
  url_map = google_compute_url_map.url_map.id
}

resource "google_compute_global_address" "lb_ip" {
  name    = "rosariosis-lb-ip"
  project = var.project_id
}

resource "google_compute_global_forwarding_rule" "http_forwarding_rule" {
  name                  = "rosariosis-http-forwarding-rule"
  project               = var.project_id
  target                = google_compute_target_http_proxy.http_proxy.id
  port_range            = "80"
  ip_address            = google_compute_global_address.lb_ip.address
  load_balancing_scheme = "EXTERNAL_MANAGED"
}
