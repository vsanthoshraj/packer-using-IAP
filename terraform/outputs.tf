output "vm_name" {
  description = "The name of the private VM instance."
  value       = google_compute_instance.build_vm.name
}

output "vm_internal_ip" {
  description = "The internal IP address of the private VM instance."
  value       = google_compute_instance.build_vm.network_interface[0].network_ip
}

output "service_account_email" {
  description = "The email of the dedicated Packer build service account."
  value       = google_service_account.build_sa.email
}

output "gcloud_iap_ssh_command" {
  description = "Command to SSH directly into the private VM using IAP tunnel."
  value       = "gcloud compute ssh ${google_compute_instance.build_vm.name} --zone=${var.zone} --tunnel-through-iap --project=${var.project_id}"
}

output "gcloud_iap_tunnel_command" {
  description = "Command to open a local TCP tunnel to port 22 on the private VM."
  value       = "gcloud compute start-iap-tunnel ${google_compute_instance.build_vm.name} 22 --zone=${var.zone} --project=${var.project_id} --local-host-port=localhost:2222"
}

