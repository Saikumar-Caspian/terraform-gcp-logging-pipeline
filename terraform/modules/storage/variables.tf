variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
}
variable "log_writer_sa_email" {
  description = "Service account email allowed to write logs"
  type        = string
}
