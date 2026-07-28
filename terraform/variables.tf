variable "project_id" {
  type        = string
  description = "The Google Cloud Project ID where resources will be created."
}

variable "region" {
  type        = string
  description = "The GCP region for network and compute resources."
  default     = "us-central1"
}

variable "zone" {
  type        = string
  description = "The GCP zone for the VM instance."
  default     = "us-central1-a"
}

variable "user_email" {
  type        = string
  description = "The Google Cloud user email address granted IAP SSH access."
}

variable "network_name" {
  type        = string
  description = "Name of the custom VPC network."
  default     = "packer-vpc"
}

variable "subnet_name" {
  type        = string
  description = "Name of the private subnet."
  default     = "packer-subnet"
}

variable "subnet_cidr" {
  type        = string
  description = "CIDR block for the private subnet."
  default     = "10.0.1.0/24"
}
