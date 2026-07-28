# GCP Infrastructure for Packer Builds via IAP

This repository contains modular **Terraform** code to deploy a secure Google Cloud Platform (GCP) infrastructure for building custom machine images with HashiCorp **Packer**.

---

## 🏗️ Infrastructure Architecture

The Terraform scripts create a completely private build environment:

- **Custom VPC & Private Subnet**: Isolated networking without auto-subnets.
- **Cloud Router & Cloud NAT**: Enables outbound internet access for package installation without exposing a public IP.
- **Identity-Aware Proxy (IAP) Firewall Rule**: Restricts SSH access exclusively to Google's IAP IP range (`35.235.240.0/20`).
- **Dedicated Service Account**: Custom service account for the build VM with scoped permissions.
- **IAM Role Bindings**: Grants `roles/iap.tunnelResourceAccessor` and `roles/iam.serviceAccountUser` to the target user.
- **Private Compute Engine VM**: Ubuntu 24.04 LTS `e2-micro` instance with OS Login enabled and NO external IP.

---

## 📁 Repository Structure

```
.
├── README.md
└── terraform/
    ├── firewall.tf          # IAP SSH ingress firewall rule
    ├── iam.tf               # IAP tunnel & SA IAM role bindings
    ├── network.tf           # Custom VPC, Subnet, Router, Cloud NAT
    ├── outputs.tf           # VM info and ready-to-run gcloud commands
    ├── provider.tf          # Terraform & Google provider config
    ├── service-account.tf   # Build VM Service Account
    ├── terraform.tfvars     # User configuration variables
    ├── terraform.tfvars.example # Sample variable template
    ├── variables.tf         # Input variable declarations
    └── vm.tf                # Private Compute Engine instance
```

---

## 🚀 Quick Start

### 1. Prerequisites
- [Terraform](https://developer.hashicorp.com/terraform/downloads) `>= 1.3.0`
- [Google Cloud SDK (gcloud)](https://cloud.google.com/sdk/docs/install)
- GCP Project with Compute Engine API enabled.

### 2. Configure Variables
Copy the example variables file and edit your values:
```bash
cd terraform
cp terraform.tfvars.example terraform.tfvars
```

Update `terraform.tfvars`:
```hcl
project_id = "your-gcp-project-id"
region     = "us-central1"
zone       = "us-central1-a"
user_email = "user@example.com"
```

### 3. Deploy Infrastructure
```bash
terraform init
terraform plan
terraform apply
```

---

## 🔑 Accessing the Private VM

Once `terraform apply` finishes, use the generated outputs to connect to your instance:

### Direct SSH via IAP Tunnel
```bash
gcloud compute ssh packer-build-vm \
  --zone=us-central1-a \
  --tunnel-through-iap \
  --project=your-gcp-project-id
```

### Start Local Port Forwarding Tunnel
```bash
gcloud compute start-iap-tunnel packer-build-vm 22 \
  --zone=us-central1-a \
  --project=your-gcp-project-id \
  --local-host-port=localhost:2222
```

---

## 🧹 Clean Up

To destroy all created cloud resources:
```bash
terraform destroy
```
