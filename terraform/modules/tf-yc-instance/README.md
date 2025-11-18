# Модуль `tf-yc-instance`

Создаёт ВМ в Yandex Cloud с предустановленным пользователем `ansible`.

## Зависимости
- Сеть и подсеть (обычно от модуля `tf-yc-network`)
- Образ ОС (например, Ubuntu 22.04)

## Провайдер
- `yandex-cloud/yandex`

## Входные переменные
| Имя | Тип | По умолчанию | Описание |
|-----|-----|--------------|----------|
| `name` | `string` | `"chapter5-lesson2-046-37"` | Имя ВМ |
| `zone` | `string` | `"ru-central1-a"` | Зона |
| `platform_id` | `string` | `"standard-v3"` | Платформа |
| `cores`, `memory`, `disk_size` | `number` | `2`, `2`, `10` | Характеристики |
| `ssh_pub_key` | `string` | — | Публичный SSH-ключ |
| `network_id`, `subnet_id` | `string` | — | Сеть и подсеть |
| `image_id` | `string` | — | ID образа (обязательно!) |

## Выходные значения
| Имя | Описание |
|-----|----------|
| `id` | ID ВМ |
| `external_ip` | Внешний IP (через NAT) |