provider "google" {
  project = var.project_id
  region  = var.region
}

# Own service account for the VM
resource "google_service_account" "vm" {
  account_id   = var.service_account_id
  display_name = "Service account for ${var.vm_name}"
}

# Only permission: write logs
resource "google_project_iam_member" "log_writer" {
  project = var.project_id
  role    = "roles/logging.logWriter"
  member  = "serviceAccount:${google_service_account.vm.email}"
}

resource "google_compute_instance" "vm" {
  name         = var.vm_name
  machine_type = var.machine_type
  zone         = var.zone
  tags         = var.network_tags

  # Terraform may stop the VM to change machine type etc.
  allow_stopping_for_update = true

  boot_disk {
    initialize_params {
      image = var.image
      size  = var.disk_size_gb
      type  = "pd-balanced"
    }
  }

  # No access_config block = no public IP
  network_interface {
    subnetwork = var.subnetwork
  }

  shielded_instance_config {
    enable_secure_boot          = true
    enable_vtpm                 = true
    enable_integrity_monitoring = true
  }

  service_account {
    email  = google_service_account.vm.email
    scopes = ["cloud-platform"]
  }

  # SSH access controlled by IAM
  metadata = {
    enable-oslogin = "TRUE"
  }

  labels = {
    app         = var.app_name
    environment = var.environment
    owner       = var.owner
    cost_centre = var.cost_centre
  }
}