resource "google_service_account" "vm_sa" {
  account_id   = "log-uploader-sa"
  display_name = "Service account for log uploader VM"
}



resource "google_compute_instance" "log_vm" {
  name         = "log-uploader-vm-v2"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
    }
  }

  network_interface {
    network = "default"
    access_config {}
  }

  service_account {
    email  = google_service_account.vm_sa.email
    scopes = ["https://www.googleapis.com/auth/cloud-platform"]
  }

  metadata_startup_script = <<-EOF
  #!/bin/bash
  set -e

  LOGFILE="/var/log/startup-script.log"
  exec > >(tee -a $LOGFILE) 2>&1

  echo "Startup script started at $(date)"

  # Wait for network and metadata
  sleep 30

  apt-get update -y
  apt-get install -y curl apt-transport-https ca-certificates gnupg

  curl https://packages.cloud.google.com/apt/doc/apt-key.gpg | apt-key add -
  echo "deb https://packages.cloud.google.com/apt cloud-sdk main" \
    > /etc/apt/sources.list.d/google-cloud-sdk.list

  apt-get update -y
  apt-get install -y google-cloud-sdk

  LOG_SOURCE="/var/log/syslog"
  if [ ! -f "$LOG_SOURCE" ]; then
    LOG_SOURCE="/var/log/syslog.1"
  fi

  TIMESTAMP=$(date +"%Y%m%d-%H%M%S")
  gcloud storage cp "$LOG_SOURCE" \
  "gs://${var.bucket_name}/syslog-$${TIMESTAMP}.log"


  echo "Upload finished at $(date)"
EOF

}
