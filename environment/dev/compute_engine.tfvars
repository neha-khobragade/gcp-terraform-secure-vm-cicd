project_id         = "reliable-vector-511307-h6"
region             = "asia-south1"
zone               = "asia-south1-a"
vm_name            = "loan-app-vm-dev"
machine_type       = "e2-small"
image              = "debian-cloud/debian-12"
disk_size_gb       = 10
subnetwork         = "default"
network_tags       = ["loan-app"]
service_account_id = "loan-app-sa"

app_name    = "loan-app"
environment = "dev"
owner       = "neha"
cost_centre = "cc-1001"