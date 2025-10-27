output "static_ip_name" {
  description = "Ingress Static IP Name"
  value       = google_compute_global_address.gke_ingress_ip.name
}

output "static_ip_address" {
  description = "Ingress Static IP"
  value       = google_compute_global_address.gke_ingress_ip.address
}
