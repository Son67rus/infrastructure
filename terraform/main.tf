# Модуль сети
module "network" {
  source = "./modules/tf-yc-network"

<<<<<<< HEAD
  network_zones = ["ru-central1-a", "ru-central1-b", "ru-central1-c"]
=======
  network_zones = ["ru-central1-a"]  
>>>>>>> bde25b6 (12345)
}

# Модуль ВМ
module "instance" {
  source = "./modules/tf-yc-instance"

  name        = var.instance_name
  zone        = var.instance_zone
  platform_id = "standard-v3"
  cores       = var.instance_cores
  memory      = var.instance_memory
  disk_size   = var.instance_disk_size
<<<<<<< HEAD
  ssh_pub_key = file(var.ssh_public_key)

  network_id = module.network.network_id
  subnet_id  = module.network.subnet_ids[var.instance_zone]
  image_id   = "fd88jdvngivc0n3vuoq7"  
=======
  ssh_pub_key = var.ssh_public_key

  network_id = module.network.network_id
  subnet_id  = module.network.subnet_ids[var.instance_zone]
  image_id   = "fd88jdvngivc0n3vuoq7"
>>>>>>> bde25b6 (12345)
}

# Вывод IP
output "instance_ip" {
<<<<<<< HEAD
  value = module.instance.external_ip
=======
  value       = module.instance.external_ip
>>>>>>> bde25b6 (12345)
  description = "Внешний IP-адрес созданной ВМ"
}