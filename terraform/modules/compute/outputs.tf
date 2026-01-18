output "vm_name" {
  description = "Name of the log uploader VM"
  value       = google_compute_instance.log_vm.name
}
output "vm_service_account_email" {
  value = google_service_account.vm_sa.email
}
