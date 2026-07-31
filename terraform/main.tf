# Enable required GCP APIs
resource "google_project_service" "gcp_services" {
  for_each = toset([
    "compute.googleapis.com",
    "servicenetworking.googleapis.com",
    "sqladmin.googleapis.com",
    "vpcaccess.googleapis.com",
    "run.googleapis.com",
    "artifactregistry.googleapis.com"
  ])

  project            = var.project_id
  service            = each.key
  disable_on_destroy = false
}

module "networking" {
  source     = "./modules/networking"
  project_id = var.project_id
  region     = var.region

  depends_on = [google_project_service.gcp_services]
}

module "database" {
  source      = "./modules/database"
  project_id  = var.project_id
  region      = var.region
  network_id  = module.networking.vpc_id
  db_password = var.db_password
  db_user     = var.db_user
  db_name     = var.db_name

  depends_on = [
    google_project_service.gcp_services,
    module.networking.private_vpc_connection_id
  ]
}

module "cloud_run" {
  source        = "./modules/cloud_run"
  project_id    = var.project_id
  region        = var.region
  db_connection = module.database.connection_name
  db_host       = module.database.private_ip_address
  db_user       = var.db_user
  db_password   = var.db_password
  db_name       = var.db_name
  vpc_connector = module.networking.connector_id
  image         = var.image

  depends_on = [google_project_service.gcp_services]
}

module "cloudflare" {
  source        = "./modules/cloudflare"
  zone_id       = var.cloudflare_zone_id
  domain_name   = var.domain_name
  lb_ip_address = module.cloud_run.lb_ip_address
}

module "cicd" {
  source     = "./modules/cicd"
  project_id = var.project_id
  region     = var.region

  depends_on = [google_project_service.gcp_services]
}
