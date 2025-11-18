data "yandex_vpc_network" "default" {
  name = "default"
}

resource "yandex_vpc_subnet" "this" {
  for_each = {
    for i, zone in var.network_zones :
    zone => {
      index = i
    }
  }

  name           = "subnet-${each.key}"
  zone           = each.key
  network_id     = data.yandex_vpc_network.default.id
  v4_cidr_blocks = ["192.168.${each.value.index + 10}.0/24"]
}