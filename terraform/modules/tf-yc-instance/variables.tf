variable "name" {
  type        = string
  description = "chapter5-lesson2-046-37"
  default     = "chapter5-lesson2-046-37"
}

variable "zone" {
  type        = string
  description = "Зона размещения"
  default     = "ru-central1-a"
}

variable "platform_id" {
  type        = string
  description = "Платформа (например, 'standard-v3')"
  default     = "standard-v3"
}

variable "cores" {
  type        = number
  description = "Количество ядер"
  default     = 2
}

variable "memory" {
  type        = number
  description = "ОЗУ (GiB)"
  default     = 2
}

variable "disk_size" {
  type        = number
  description = "Размер диска (GiB)"
  default     = 10
}

variable "ssh_pub_key" {
  type        = string
  description = "Содержимое публичного SSH-ключа"
}

variable "network_id" {
  type        = string
  description = "ID сети"
}

variable "subnet_id" {
  type        = string
  description = "ID подсети"
}

variable "image_id" {
  type        = string
  description = "ID образа ОС (например, Ubuntu 22.04)"
  # default можно не ставить — пусть задаётся извне
}