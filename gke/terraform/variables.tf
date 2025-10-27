variable "project_id" {
  description = "GCP Project ID"
  type        = string
  default     = "rd-gateway"
}

variable "region" {
  description = "Ingress Region"
  type        = string
  default     = "asia-east1"
}

variable "ip_name" {
  description = "Ingress Static IP"
  type        = string
  default     = "rms-workflow-assist-static-ip"
}
