# Модуль сети
module "network" {
  source        = "./modules/tf-yc-network"
  network_zones = ["ru-central1-a"]
}

# Модуль ВМ
module "instance" {
  source        = "./modules/tf-yc-instance"
  zone          = var.instance_zone
  ssh_pub_key   = var.ssh_public_key
  network_id    = module.network.network_id
  subnet_id     = module.network.subnet_ids[var.instance_zone]
  image_id      = "fd88jdvngivc0n3vuoq7"
}
# Вывод IP
output "instance_ip" {
  value       = module.instance.external_ip
  description = "Public IP address of the instance"
}