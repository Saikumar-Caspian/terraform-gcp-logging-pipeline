Terraform GCP Logging Pipeline
Overview

This project demonstrates how to provision Google Cloud infrastructure using Terraform to:

Create a Cloud Storage bucket for log storage

Deploy a Compute Engine VM

Automatically upload VM logs to Cloud Storage using a startup script

The implementation follows a modular Terraform design with clear separation between storage and compute resources.

Architecture
Compute Engine VM
   └── Startup Script
         └── Uploads logs
               └── Cloud Storage Bucket


The VM uploads logs automatically during startup

Authentication is handled using a VM service account

Infrastructure is fully reproducible using Terraform

Project Structure
terraform/
├── main.tf
├── providers.tf
├── variables.tf
├── outputs.tf
├── modules/
│   ├── storage/
│   │   ├── main.tf
│   │   ├── variables.tf
│   │   └── outputs.tf
│   └── compute/
│       ├── main.tf
│       ├── variables.tf
│       └── outputs.tf

Features Implemented

Cloud Storage bucket with:

Versioning enabled

Uniform bucket-level access

Compute Engine VM:

Uses a startup script

Uploads system logs automatically to Cloud Storage

Service account–based authentication (no keys)

Modular and reusable Terraform code

Prerequisites

Google Cloud project with billing enabled

Required APIs enabled:

Compute Engine API

Cloud Storage API

IAM API

Terraform ≥ 1.5

Google Cloud SDK (for authentication)

How to Use
1. Authenticate with Google Cloud
gcloud auth login
gcloud auth application-default login
gcloud config set project <PROJECT_ID>

2. Initialize Terraform
cd terraform
terraform init

3. Review the Plan
terraform plan

4. Apply the Configuration
terraform apply


Confirm with yes when prompted.

Verification

After deployment:

Go to Cloud Storage → Buckets

Open the log bucket

Verify the presence of files like:

syslog-YYYYMMDD-HHMMSS.log


This confirms:

The VM started successfully

The startup script executed

Logs were uploaded automatically

Cleanup

To remove all resources:

terraform destroy

Key Learnings

Startup scripts can be used for one-time automated tasks on VM boot

Using gcloud storage cp avoids implicit LIST permission issues seen with gsutil

Proper OAuth scopes and IAM roles are critical for VM-based authentication

Modular Terraform design improves clarity and maintainability

Notes

Terraform state files are intentionally excluded from version control

This setup is suitable for learning, labs, and demonstrations

Author

Saikumar
