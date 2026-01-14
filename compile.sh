#!/bin/bash
# Скрипт компиляции полной версии

echo "=========================================="
echo "🚀 Компиляция Atomfil AI v1.0 Desktop"
echo "=========================================="

# Проверяем наличие HTML файла
if [ ! -f "atomfil_full.html" ]; then
    echo "❌ ОШИБКА: файл atomfil_full.html не найден!"
    echo ""
    echo "📝 ДЕЙСТВИЯ:"
    echo "1. Скопируйте ВЕСЬ ваш HTML/JS/CSS код"
    echo "2. Сохраните его в файл atomfil_full.html"
    echo "3. Запустите компиляцию снова"
    echo ""
    echo "⚡ Быстрая команда для создания файла:"
    echo "   nano atomfil_full.html"
    echo "   (вставьте весь код, Ctrl+X, Y, Enter)"
    exit 1
fi

echo "✅ Найден файл: atomfil_full.html"

# Установка зависимостей
echo ""
echo "🔧 Проверка зависимостей..."

if ! command -v g++ &> /dev/null; then
    echo "📦 Установка g++..."
    sudo apt install -y g++
fi

if ! pkg-config --exists gtk+-3.0 webkit2gtk-4.1; then
    echo "📦 Установка GTK и WebKit..."
    sudo apt install -y libgtk-3-dev libwebkit2gtk-4.1-dev
fi

# Компиляция
echo ""
echo "🔨 Компиляция программы..."
g++ -std=c++11 main.cpp \
    `pkg-config --cflags --libs gtk+-3.0 webkit2gtk-4.1` \
    -o atomfilai

# Проверка результата
if [ -f "atomfilai" ]; then
    echo ""
    echo "🎉 КОМПИЛЯЦИЯ УСПЕШНА!"
    echo "=========================================="
    echo ""
    echo "📋 ФАЙЛЫ В ПРОЕКТЕ:"
    echo "   atomfilai          - Скомпилированная программа"
    echo "   atomfil_full.html  - Ваш полный HTML/JS/CSS код"
    echo "   main.cpp          - Исходный код программы"
    echo ""
    echo "🚀 ЗАПУСК ПРОГРАММЫ:"
    echo "   ./atomfilai"
    echo ""
    echo "💡 ПРИМЕЧАНИЯ:"
    echo "   - Все ваши функции будут работать"
    echo "   - Сохранение в файлы работает"
    echo "   - Интернет нужен только для шрифтов"
    echo ""
else
    echo ""
    echo "❌ ОШИБКА КОМПИЛЯЦИИ!"
    echo "=========================================="
    exit 1
fi