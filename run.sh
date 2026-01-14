#!/bin/bash
# Скрипт запуска

echo "▶️  Запуск Atomfil AI v1.0..."

# Проверяем HTML файл
if [ ! -f "atomfil_full.html" ]; then
    echo "❌ Ошибка: atomfil_full.html не найден"
    echo ""
    echo "Создайте файл с вашим кодом:"
    echo "1. Откройте atomfil_full.html в редакторе"
    echo "2. Вставьте ВЕСЬ ваш HTML/JS/CSS код"
    echo "3. Сохраните и запустите снова"
    exit 1
fi

# Проверяем программу
if [ ! -f "./atomfilai" ]; then
    echo "❌ Ошибка: программа не скомпилирована"
    echo ""
    echo "Сначала выполните:"
    echo "   chmod +x compile.sh"
    echo "   ./compile.sh"
    exit 1
fi

echo "✅ Запуск..."
./atomfilai