variable "yc_token" {
  type        = string
  description = "t1.9euelZrPm5yNx87Gl5uKmZuJis2ezO3rnpWaj8vLnZaYmsiSzM7Pj5uayo_l8_cvLg83-e8hXBpd_t3z929cDDf57yFcGl3-1eL17Iac0ZCeiouX0Y-KnZOWnNKMm5Tt-ZCPmpGWm83n9euelZrHlJqdm5mMlJuRjIuLz8aJke_8xeuelZrHlJqdm5mMlJuRjIuLz8aJkb3rnpWazcaLm5zNlJOazcqdx4uLjpu164ac0ZaektGQj5qRlpvSjJqNiZqN.CXj73V21LJmLDc-GgGnR-Skx6MQlcrFkoULW0vYLdtIuCuXMlZuitRMRCq8QG4cRb0ghA-rCX2AjwyaREhRiAA"
  sensitive   = true
}

variable "yc_cloud_id" {
  type        = string
  description = "b1g3jddf4nv5e9okle7p"
}

variable "yc_folder_id" {
  type        = string
  description = "b1gb7g8oc63gn4249qog"
}

provider "yandex" {
  token     = var.yc_token
  cloud_id  = var.yc_cloud_id
  folder_id = var.yc_folder_id
}