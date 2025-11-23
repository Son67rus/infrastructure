variable "instance_name" {
  type    = string
  default = "chapter5-lesson2-046-37"
}

variable "instance_zone" {
  type        = string
  default     = "ru-central1-a"
  description = "Зона размещения ВМ"
}

variable "instance_cores" {
  type        = number
  default     = 2
}

variable "instance_memory" {
  type        = number
  default     = 2  # GiB
}

variable "instance_disk_size" {
  type        = number
  default     = 10  # GiB
}

variable "ssh_public_key" {
  type        = string
  description = "Путь к публичному SSH-ключу (например, '~/.ssh/id_ed25519.pub')"
}

variable "preemptible" {
  description = "Запускать ли ВМ как прерываемую (spot)"
  type        = bool
  default     = false
}