# Grant IAP-secured Tunnel User role to the specified user
resource "google_project_iam_member" "iap_tunnel_user" {
  project = var.project_id
  role    = "roles/iap.tunnelResourceAccessor"
  member  = "user:${var.user_email}"
}

# Grant Service Account User role so the user can act as the build service account
resource "google_service_account_iam_member" "sa_user" {
  service_account_id = google_service_account.build_sa.name
  role               = "roles/iam.serviceAccountUser"
  member             = "user:${var.user_email}"
}
