output "storage_bucket_name" {
  description = "Log storage bucket name"
  value       = module.storage.bucket_name
}
output "vm_name" {
  description = "Compute Engine VM name"
  value       = module.compute.vm_name
}
