resource "google_storage_bucket" "log_bucket" {
  name     = "${var.project_id}-logs"
  location = var.region

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }

  logging {
    log_bucket = "${var.project_id}-bucket-access-logs"
  }

  lifecycle_rule {
    condition {
      age = 90
    }
    action {
      type = "Delete"
    }
  }
}
resource "google_storage_bucket" "access_log_bucket" {
  name     = "${var.project_id}-bucket-access-logs"
  location = var.region

  uniform_bucket_level_access = true

  versioning {
    enabled = true
  }
}
resource "google_storage_bucket_iam_member" "vm_object_creator" {
  bucket = google_storage_bucket.log_bucket.name
  role   = "roles/storage.objectCreator"
  member = "serviceAccount:log-uploader-sa@${var.project_id}.iam.gserviceaccount.com"
}

resource "google_storage_bucket_iam_member" "vm_object_viewer" {
  bucket = google_storage_bucket.log_bucket.name
  role   = "roles/storage.objectViewer"
  member = "serviceAccount:log-uploader-sa@${var.project_id}.iam.gserviceaccount.com"
}
resource "google_storage_bucket_iam_member" "vm_object_admin" {
  bucket = google_storage_bucket.log_bucket.name
  role   = "roles/storage.objectAdmin"
  member = "serviceAccount:${var.log_writer_sa_email}"
}

