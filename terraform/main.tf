module "storage" {
  source              = "./modules/storage"
  project_id          = var.project_id
  region              = var.region
  log_writer_sa_email = module.compute.vm_service_account_email
}

module "compute" {
  source      = "./modules/compute"
  project_id  = var.project_id
  zone        = var.zone
  bucket_name = module.storage.bucket_name
}
