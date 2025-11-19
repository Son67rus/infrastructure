# Terraform Infrastructure for Yandex Cloud

## Описание
Проект автоматизирует развертывание виртуальных машин в Yandex Cloud с использованием Terraform.

## Состав
- `main.tf` — инициализация провайдера и вызов модулей  
- `variables.tf` — входные переменные  
- `outputs.tf` — выводимые значения (публичные IP и т.п.)  
- `modules/tf-yc-instance/` — модуль создания ВМ  
- `terraform.tfvars.example` — пример заполнения переменных

## Требования
- Terraform v1.9.5+  
- Yandex Cloud CLI (`yc`) с настроенными правами  
- OAuth-токен, cloud_id, folder_id

## Использование
1. Скопируйте `terraform.tfvars.example` → `terraform.tfvars` и заполните  
2. Выполните:  
   ```bash
   terraform init
   terraform plan
   terraform apply