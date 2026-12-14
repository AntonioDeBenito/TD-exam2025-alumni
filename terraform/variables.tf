
variable "gcp-project" {
  description = "GCP project"
  default     = "imat-td-2026-202313676"
}

variable "gcp-network" {
  description = "GCP network"
  default     = "default"
}

variable "gcp-region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}
variable "gcp-zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-c"
}
variable "gcp-cluster-name" {
  description = "Cluster name"
  type        = string
  default     = "antonio-cluster"
}

variable "gcp-node-count" {
  description = "K8s Worker nodes"
  default     = 2
}
variable "gcp-node-size" {
  description = "K8s Worker nodes"
  type        = string
  default     = ""
}
variable "gcp-bucket-name" {
  description = "Bucket Name"
  type        = string
  default     = "antonio-bucket-examen-final"
}
