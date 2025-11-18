variable "network_zones" {
  type        = list(string)   # ← было set(string)
  description = "Список зон, в которых создаются подсети"
  default     = ["ru-central1-a", "ru-central1-b", "ru-central1-c"]
}