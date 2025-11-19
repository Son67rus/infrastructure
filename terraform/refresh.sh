#!/bin/bash
# refresh.sh — безопасное обновление токена для Terraform

set -e

# Получаем чистый токен
NEW_TOKEN=$(yc iam create-token 2>/dev/null | tr -d '\n')

if [ -z "$NEW_TOKEN" ]; then
  echo "❌ Не удалось получить токен. Выполните: yc init"
  exit 1
fi

# Экспортируем для Terraform (TF_VAR_)
export TF_VAR_yc_token="$NEW_TOKEN"
export TF_VAR_yc_cloud_id="b1g3jddf4nv5e9okle7p"
export TF_VAR_yc_folder_id="b1gb7g8oc63gn4249qog"

# Опционально: для Ansible
export YC_TOKEN="$NEW_TOKEN"

EXPIRES=$(date -d '+12 hours' '+%H:%M')
echo "✅ Токен обновлён. Действует до $EXPIRES. Готов к terraform/ansible."