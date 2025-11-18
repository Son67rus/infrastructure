data "yandex_vpc_network" "default" {
  name = "default"
}

resource "yandex_vpc_subnet" "this" {
  for_each = var.network_zones

  name           = "subnet-${each.value}"
  zone           = each.value
  network_id     = data.yandex_vpc_network.default.id
  v4_cidr_blocks = ["192.168.${index(var.network_zones, each.value) + 10}.0/24"]
}