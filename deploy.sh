#!/bin/bash

# --- Настройки для сайта yesbts.com ---
USER="jpopfeed_com_usr29"
SERVER="31.129.46.17"
PATH_SITE="/var/www/jpopfeed_com_usr29/data/www/jpopfeed.com"
ARCHIVE_NAME="public.tar.gz"

echo ">>> 1. Сборка сайта Hugo (Blonde theme) и архивация (Локально)..."
# Тема Blonde поддерживает минификацию
hugo --minify

# Создаем Gzip-архив из папки public.
tar -czf ${ARCHIVE_NAME} public

echo ">>> 2. Выгрузка архива одним файлом (БЕЗ ПАРОЛЯ)..."
# Копируем один файл, что намного быстрее
scp ${ARCHIVE_NAME} ${USER}@${SERVER}:${PATH_SITE}

echo ">>> 3. Удаленная распаковка, очистка и присвоение прав (На Сервере)..."
# Выполняем все команды на сервере в одной SSH-сессии.
ssh ${USER}@${SERVER} "
    cd ${PATH_SITE} || exit;
    # Распаковываем, перезаписываем и убираем папку public/ из пути
    tar -xzf ${ARCHIVE_NAME} --overwrite --strip-components 1;
    
    # Удаляем архив с сервера
    rm ${ARCHIVE_NAME};
    
    # Устанавливаем корректные права доступа (755 для папок, 644 для файлов)
    find . -type d -exec chmod 755 {} \; && find . -type f -exec chmod 644 {} \;"
    
echo ">>> 4. Локальная очистка..."
# Удаляем локальный архив
rm ${ARCHIVE_NAME}

echo "✅ Деплой сайта discoveryworld.ru полностью завершен!"
