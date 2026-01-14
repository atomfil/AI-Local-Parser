#!/bin/bash
# Установка зависимостей

echo "📦 Установка зависимостей..."
sudo apt update
sudo apt install -y g++ libgtk-3-dev libwebkit2gtk-4.0-dev
echo "✅ Зависимости установлены"