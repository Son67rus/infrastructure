resource "yandex_compute_instance" "this" {
  name        = var.name
  zone        = var.zone
  platform_id = var.platform_id
  hostname    = var.name

  resources {
    cores  = var.cores
    memory = var.memory
  }

  boot_disk {
    initialize_params {
      image_id = var.image_id
      size     = var.disk_size
    }
  }

  network_interface {
    subnet_id = var.subnet_id
    nat       = true
  }

  metadata = {
    user-data = <<-EOF
      #cloud-config
      users:
        - name: ansible
          groups: ansible, sudo
          shell: /bin/bash
          sudo: ['ALL=(ALL) NOPASSWD:ALL']
          ssh_authorized_keys:
            - ${chomp(var.ssh_pub_key)}
      EOF
  }
}
