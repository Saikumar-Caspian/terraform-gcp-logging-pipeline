output "bucket_name" {
  description = "Primary Cloud Storage bucket used for log ingestion"
  value       = google_storage_bucket.log_bucket.name
}
