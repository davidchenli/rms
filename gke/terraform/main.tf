# 設定 Google Cloud Provider
provider "google" {
  project = var.project_id
  region  = var.region
}

# 建立一個給 GKE Ingress 使用的靜態外部 IP 位址
resource "google_compute_global_address" "gke_ingress_ip" {
  name         = var.ip_name
  project      = var.project_id
  address_type = "EXTERNAL"

  # 注意：GKE 預設的 Ingress Controller (ingress-gce) 會建立一個
  # "Global" 外部 HTTP(S) 負載平衡器。因此，這裡的 IP 位址也必須是 Global 的。
  # 在 Terraform 中，只要不指定 "region" 欄位，預設建立的就是 Global IP。
}
