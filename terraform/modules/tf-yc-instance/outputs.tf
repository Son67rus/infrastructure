output "id" {
  value       = yandex_compute_instance.this.id
  description = "ID ВМ"
}

output "external_ip" {
  value       = yandex_compute_instance.this.network_interface[0].nat_ip_address
  description = "Внешний IP-адрес"
}