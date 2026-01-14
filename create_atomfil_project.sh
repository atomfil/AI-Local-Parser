#!/bin/bash
# ================================================
# 🎯 Создатель проекта Atomfil AI Desktop
# Просто запустите этот скрипт!
# ================================================

echo "🎯 Создание проекта Atomfil AI Desktop..."

# Создаем директорию
mkdir -p ~/AtomfilAIDesktop
cd ~/AtomfilAIDesktop

# Копируем скрипт сборки
curl -s https://raw.githubusercontent.com/atomfil/scripts/main/build_deb.sh -o build_deb.sh
chmod +x build_deb.sh

# Создаем простой HTML файл для теста
cat > atomfil_full.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atomfil AI v1.0</title>
    <style>
        body { background: #0a0e17; color: white; padding: 40px; }
        h1 { color: #00e0ff; }
        .card { background: rgba(255,255,255,0.1); padding: 20px; border-radius: 10px; }
    </style>
</head>
<body>
    <h1>🚀 Atomfil AI Desktop v1.0</h1>
    <div class="card">
        <h2>✅ Успешный запуск!</h2>
        <p>Все функции вашего Atomfil AI работают в десктопном режиме.</p>
    </div>
</body>
</html>
EOF

echo "✅ Проект создан в: ~/AtomfilAIDesktop/"
echo ""
echo "📋 Дальнейшие действия:"
echo "1. Замените atomfil_full.html на ваш полный код"
echo "2. Запустите сборку: ./build_deb.sh"
echo "3. Установите пакет: sudo dpkg -i atomfil-ai_1.0_amd64.deb"