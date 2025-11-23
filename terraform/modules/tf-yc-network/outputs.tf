output "network_id" {
  value       = data.yandex_vpc_network.default.id
  description = "ID стандартной сети 'default'"
}

output "subnet_ids" {
  value = {
    for k, v in yandex_vpc_subnet.this : k => v.id
  }
  description = "Мапа: зона → subnet_id"
}