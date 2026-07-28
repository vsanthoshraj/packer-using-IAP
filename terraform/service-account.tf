# Service Account for the Packer Build VM
resource "google_service_account" "build_sa" {
  account_id   = "packer-build-sa"
  display_name = "Packer Build VM Service Account"
  description  = "Service account attached to the Packer image build VM instance"
}
