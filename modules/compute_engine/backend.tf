terraform {
  backend "gcs" {}
  bucket = "neha-tfstate-secure-vm-cicd"
  prefix = ""
}