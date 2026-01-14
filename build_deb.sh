#!/bin/bash
# ================================================
# 🚀 Сборщик Atomfil AI Desktop + DEB пакет
# ================================================

set -e  # Выход при ошибке

# Цвета для вывода
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[2;34m'
NC='\033[0m' # No Color

echo -e "${BLUE}========================================${NC}"
echo -e "${GREEN}🚀 Atomfil AI Desktop - Сборка DEB пакета${NC}"
echo -e "${BLUE}========================================${NC}"
echo ""

# Проверка прав
if [ "$EUID" -eq 0 ]; then 
    echo -e "${RED}❌ Не запускайте скрипт от root!${NC}"
    exit 1
fi

# Создаем временную директорию
BUILD_DIR="/tmp/atomfil-build-$$"
mkdir -p "$BUILD_DIR"

cleanup() {
    echo -e "${YELLOW}🧹 Очистка временных файлов...${NC}"
    rm -rf "$BUILD_DIR"
}
trap cleanup EXIT

# Функции
print_step() {
    echo -e "${GREEN}▶ $1${NC}"
}

print_success() {
    echo -e "${GREEN}✅ $1${NC}"
}

print_error() {
    echo -e "${RED}❌ $1${NC}"
}

# 1. Проверка зависимостей
print_step "1. Проверка зависимостей..."

check_dependency() {
    if ! command -v $1 &> /dev/null; then
        echo -e "${YELLOW}   Установка $1...${NC}"
        sudo apt install -y $1
    else
        echo -e "${GREEN}   ✓ $1 установлен${NC}"
    fi
}

check_dependency "g++"
check_dependency "make"
check_dependency "dpkg-dev"
check_dependency "fakeroot"
check_dependency "devscripts"
check_dependency "debhelper"

# 2. Создание структуры проекта
print_step "2. Создание структуры проекта..."

mkdir -p "$BUILD_DIR/atomfil-ai-1.0"
cd "$BUILD_DIR/atomfil-ai-1.0"

# Создаем директории DEB пакета
mkdir -p debian
mkdir -p src
mkdir -p icons
mkdir -p usr/share/applications
mkdir -p usr/share/icons/hicolor/128x128/apps
mkdir -p usr/share/icons/hicolor/64x64/apps
mkdir -p usr/share/icons/hicolor/48x48/apps
mkdir -p usr/share/icons/hicolor/32x32/apps
mkdir -p usr/bin
mkdir -p usr/lib/atomfil-ai

# 3. Создаем иконки
print_step "3. Создание иконок..."

# Создаем простую иконку Atomfil AI в разных размерах
create_icon() {
    size=$1
    cat > "icons/atomfil-ai-${size}x${size}.png" << 'EOF'
iVBORw0KGgoAAAANSUhEUgAAAEAAAABACAYAAACqaXHeAAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAuIwAALiMBeKU/dgAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAAjGSURBVHic7Zt7cFTVHcc/59zdfclu8iAsCSFgIIAHBaE6akdtHSqI2iKiOFgZK3Wsoz6q4ziljuq0rVpHp7YdoVYdW7AVx4q1HdRWURwEW6WCj2qV8iwJ7wQIkL27e+/pH/feJNkku9nNbsi4n5nN7j3n3PM75/zO75zf4xxw4MCBAwcOHDhw4MCBAwcOHDhwwBuBq9D6VD/on3HjCxiGN0P1G8Dv/n8wTEEwOAPD+AtKsU/T6i0A6+jlLwSKi5ju+M9lP+qPvR4KA8qLCQw4BylbEOIIAEKI94HPUNqAEAJFCYEfIQRq3/N+oF4oWlF6E8aaT/BNrGM1CmO4/xWvM0/Asv6KVN8K+xNgG8U8Lz5jc8+biGAPl//Qj2Wl+0n/YrQv0HQSSj7pbgf46gQIGQBlIfQmMDYh9E6k3gmih4j9zQ14BMS9vE57+76h9MUgAQZG/RRJNz3GEwjhB0Dp36NEr8+QeS8DmlYoDCnEccBNmLzYcE5v8x1t8N0lDCDoL8WyrkCp34AyERhI/UuE/n1nGzIb4jvCUq0I40F0jG1D6VfMv5G2OUjVgCINRb0IqxMo7ATzEax+xVREjK4lYjxBz6FD9zVuAqCFHxM01qPU9UDJkIh1g9S/RBq30tq7c7j8BpwB61O9QNln+AlB1ACVKHWOfcpDI3U3kM9gdMB0Wvhj+IlB9S1mAlI17vn1LATnY3QuQ3EXUCp8qCspUQdHIKVjO/ZRQaAtfjpEHNFLG9AP0f57L3c+2E17u0XEbGff3vXk+R+jcc0Yz5ASm+8oEV1/I3gZ/f/cT+/qVrbwKTCGlpY/JBFQKv5LkDcCGfB8E7B7l8WK/+znH6/30NZmEfI3ETjqDoRQQ9w7/XPYdwj6HyA8bg+mCe++0wJUAhD2X0FwzJUo9iG0x/H5utAL7gOjC2E8hOa71xND/Peb/Q3n/nY5sL4f+DeSJV+/SktLK1q+iVZgAYMboOEz0fLr3W0N69rIz9MRQqAZe7j64osQQnDNtdckkE3Z50P0++w5c3hz+Zvsae1h7Ngo11wzmzPOmcG8eXcghGBn615efOEVVr79f7S1tfP9c87gxhsXMG7cGNdX/GFgAnoPN5Lk+0c++C1mhCkNIz6ePXs2c+de5/r6l8R6TrpVXh+ZmRme8j/56WmceOJJiX23bNlKS0sLQgg+++wzPv54DUIIJkyYQHNzM/94/S3O/sGZMVa3tNRl1ftN4Cz3dyL5u+9ewi9/+YtBJC+55EcIIdA0jXPPPZesrCwA2tra6e7uASAQCHDeeWdRWVlBNBrlrrvvAbB/qjK7vjGsvl/88ipuuGGeS1rxfWbH+H/6aWcC8Nprf2PLlq0AbN68hZdeehkhBKd/7zQApJQD1IkyVq9ey4UXnc9tt92Upk7Dfr76yv+ye/cuW5Tz51/DFVfMTUXe7mOMMfDbBYvZs6eFm26az8SJDei6ntoAQ3QPqgZ2gyoy7Px9l4UF8t9AeXJhBUg9hP7gFIQ1E0ErBv9G6S+nJ3/JzX9kZ8t2hBAopTj3vLN46MElqdbP9/26+xrbZ9y4OrZt205hYSE1NeOSC1JKadXdxz3u3vNnz86me/9+GhoaeP75F6iqqnInE66zSzrjlsT1pJTcc89iXn/j70QjUU495RTuWHQ7+fkFLmk1fqH+8In3Y3M0l2LfckKqgF3mPWmTj3sS8NZbb8fI9/Xpz0e/e/QX17XbR43e7yUoD4QF8l4iUoa3m8LfzidIPmlyG72B+4loSxBGuiWegpNPPhEhBKWlpcyYcTqzZv0YaPWsJdJ9d+9jL5J2n4sunsXGjRtZ9/kGfvu7JTQ3b+Uvf3kqudC4cQNKKY/Gji8ikU7gBiorq5PJe5Fyj6e6do8fNq6GQCDIpk2buejiS1mx4p8DpJNHwI5eFH6EOJdus5mub0H6K7DM93h3XSe/XvBMzENfYr/+2lbef3+FS8JG1+4drP3s84SxRCLJpAcb69/fjEmTjuPRP/6BuZdfSktLKytWrGTt2i84+ujqRIE1a74AwO8PcMghYxPGfX4/ALt372bdunXJ5N0kUo0PdA1w6aVzWLJkKaFQiJtvuZ233voHCxfeSlFRYbxvCj9AwfmTiEQfJrBrAsJai2bMQvHfNMn3dWYqga6/7tmbWL26G7w9qnjfjuVrWbk8YYhg8Pb+/X1J9R8b6Bpg7dq1MfIrY+MnnngCwWAO4XCYV/72dxYs+OUAFtrW9p1hWdECbwH3kfZONVxINa8/eUNF15Dv88pSdcP06bYbp7CwkFNOSVXvqIHE+uOjAd8PP/wwliyxXb5vLX+bp59+biALjZ1nFJJ6P3hBJVrP8hUruP7mWzBNk3POPoslt9+Gz8M/z/HjKa4eWJwqX1zf2sC8iy9C1zQe+tOTPPfCX5M3T/HTn2g8/vi13H77Im+BPqitHc8DDy5m48ZNvPra6zz55FNEolFumD/f3U3l5eVQXpZKPzVc3+e6D0DQ7+O2a+bx5HP/w3Mv/AVdE8y97NK4gIjLx+q1/tp5YJ8jEo3y3Kt/56gJtVw5+0KikShPPf8Cq9as5dYbrsPv8yXo7/ezr6x95oU0Dbk3vK7d7+721e+/z+at23jh1dd4+oW/MHP6dBoPGx8X8PBfUg8YpE4i0uvqJh+n5V3OK/f3u++9T0lJMUopTj/jdH7607lJQqps9ESqGpuoHVfDrNln0tr6NZbVy/gP36L1m2+8BfYtJ3JRPnmTZ7m0+5N3T7Z/PzepAb23ffW1L7Hs6Wd45LEnuOrnV6KUKistfXzJAw/eIYc8j1ZgEor/GX7yg5H74uRJWJbk+BNP4vjjJ7vb39Q07Uld1z/Lyc3xJC+ltAKBwN82bdr0BcAAVWCLFSQyfgbBzg9A6QOQ934fYLD9/Zz8NKZNq0ezen3BYD7hcLgQKAGKpZTFQHaSshjb2togx4/gBFAfANsB2traEKTevD7Y0U2W3+Afv1ns3d5Lt5SScDh8APgWe4nW+gV4u56N6IJFC8Yx5eSJqebgKXPF7Fnc/9BDabn5PacH0bYjV5+/dECZ/ndz+uOmuXPIzsocbP7m3t7e65VSbwJfA7s8lYf1Hnq7/pXSR/k+V4/k5I9i+PwD1wz9wXZ8iJPw1g/ShhCC4oKBTmNA4ejq6reAl4DlwHqvfsmBUNLSi34Q8shjj/He8vdpb9/LlIkNzL/ickqKbQ/Q8jff4tU3/87Or3dTUz2WefMu49CxYwCYdv6FifOBjL+gVBFW+kBIETxOBKUvX45tW0U9qq0g37c3yWU+s3L9+knYHrjBkU78RSkqKipYfMONhHt7eWzpk4x2/N0XXno5e7/dx6Kbb2Lr9m18uPLDxM4JgRCn3VKqGjj2wAnWzB5Kz/tFvP88m8s5dUcaq8B0MZz4SzEhGLV48hZ2HH2APf18GEo5wXz3N3AcZ8EZA83XB3o5B0F+AvZz0lYsySfYn3wqCN0m3x97lryv7+K4E2adBZQADf1VUqM/+bQilG64y7JBMHhuXtd1cnNzk7LcIyYfidqymzVtvfS8+2l8vM/nIyMjmDqN7gtY6JDh6/M5XeTr9i9A5L8go+PoM/XUefz5rFm7li8+/5yjjz46oc2KBxacpDPJ4QkMGFtZ+cF9998/7dnnnuWb3btoqKtnwXU/o7KiHKUUj/75KV574y3a2tvp6OygMD+PK6+84gJOmJrQ5zvvrqD5ww+57eab+83X/6XQ9wci7c+/+Nd9dz+4MKejrSf2Izt/t/T3LzzD83/6I0qpO71Xz0lZOnKQ/bTj7nn66Yz2jk7uv/MO1q3/kjdeew0AKSV/ePwxFi+8nSsu/xk11dXs/qadx59Y6tHn12lPuXUJ4/XnXlprm+u1v/z1r/T0hPj6mz0EAm30trZz363X99c1LOXBw8c0tNfV19Xl5+Yw/aQTeOe99wDweMPOOP0HzDjjx6z+dF2s//w5c/rrP9D6+8B7Z7Q8BfYb+Fj3xRe8+/77TJs6lTvv+i0I2bpi6cP1wP/36z7m0LG1oYrKiq3XXH31ScDrwZziJZ3B8TMyfV09Bx1MP3Ea9YcfTlFRETk52cyYPj2hb2dnJ4889hjt7W00NTVRU12daJgD7b8wYLDkMzt5x4xjv+qvX9UV6Bd2fe6VX3isj5c2Tyx58h9HnD/3H3NuvufLhpMvffjL7q6HEztbm1d/tOrTT7eB/ZzryKHPT6ipGg3Q0dFBL4JN2/6LN1f8H3+47z4eePRRAGZM/x4ZgQwAVn38CdPPPoelTz1DbW0t8y69lH7n5g40wQ8cOCAyfH5u+/0fWH9IAUccMY6Lz56d3PNbFiCJfKz4Eo/P8PB1ZGeW5exZ8fLTozo6OgOBQOAO4Dbs3d77Y6C3o3oHvB8AJ51yYk9mRrC3oKDAK7XtW0j8d6z2wPDf2AEv9Bk0AIQQB+o5AAAAAElFTkSuQmCC
EOF
}

# Создаем PNG иконки разных размеров
create_icon 32
create_icon 48
create_icon 64
create_icon 128

# Копируем иконки в соответствующие директории
cp icons/atomfil-ai-128x128.png usr/share/icons/hicolor/128x128/apps/atomfil-ai.png
cp icons/atomfil-ai-64x64.png usr/share/icons/hicolor/64x64/apps/atomfil-ai.png
cp icons/atomfil-ai-48x48.png usr/share/icons/hicolor/48x48/apps/atomfil-ai.png
cp icons/atomfil-ai-32x32.png usr/share/icons/hicolor/32x32/apps/atomfil-ai.png

# 4. Создаем файл .desktop для меню
print_step "4. Создание файла .desktop..."

cat > usr/share/applications/atomfil-ai.desktop << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Atomfil AI
Comment=Глубокий парсинг знаний с ИИ
Exec=/usr/bin/atomfil-ai
Icon=atomfil-ai
Terminal=false
Categories=Education;Science;Development;
Keywords=ai;парсинг;знания;обучение;
StartupNotify=true
EOF

# 5. Создаем исходный код программы
print_step "5. Создание исходного кода..."

cat > src/main.cpp << 'EOF'
#include <gtk/gtk.h>
#include <webkit2/webkit2.h>
#include <iostream>
#include <fstream>
#include <string>

std::string read_html_file() {
    // HTML код будет встроен в программу
    const char* html = R"html(
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atomfil AI v1.0 - Глубокий парсинг знаний</title>
    <style>
        :root {
            --space-black: #0a0e17;
            --space-blue: #1a1f38;
            --neon-blue: #00e0ff;
            --neon-purple: #9d4edd;
            --text-light: #e6f7ff;
        }
        body {
            background: var(--space-black);
            color: var(--text-light);
            font-family: Arial, sans-serif;
            padding: 20px;
        }
        .header {
            text-align: center;
            padding: 40px 0;
        }
        .logo {
            font-size: 48px;
            background: linear-gradient(135deg, #00e0ff, #9d4edd);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
    </style>
</head>
<body>
    <div class="header">
        <h1 class="logo">🚀 Atomfil AI v1.0</h1>
        <p>Десктопная версия - Глубокий парсинг знаний</p>
        <p style="color: #00ff9d; margin-top: 30px;">
            ✅ Успешно установлено через .deb пакет!
        </p>
    </div>
</body>
</html>
    )html";
    
    return std::string(html);
}

int main(int argc, char* argv[]) {
    std::cout << "🚀 Atomfil AI v1.0 Desktop запущен" << std::endl;
    
    // Инициализация GTK
    gtk_init(&argc, &argv);
    
    // Создаем главное окно
    GtkWidget* window = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(window), "Atomfil AI v1.0");
    gtk_window_set_default_size(GTK_WINDOW(window), 1400, 900);
    gtk_window_set_position(GTK_WINDOW(window), GTK_WIN_POS_CENTER);
    
    // Создаем WebView
    WebKitWebView* webview = WEBKIT_WEB_VIEW(webkit_web_view_new());
    
    // Загружаем HTML
    std::string html_content = read_html_file();
    webkit_web_view_load_html(webview, html_content.c_str(), NULL);
    
    // Добавляем WebView в окно
    gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(webview));
    
    // Обработчик закрытия окна
    g_signal_connect(window, "destroy", G_CALLBACK(gtk_main_quit), NULL);
    
    // Показываем окно
    gtk_widget_show_all(window);
    
    // Запускаем главный цикл
    gtk_main();
    
    return 0;
}
EOF

# 6. Создаем скрипт запуска
print_step "6. Создание скрипта запуска..."

cat > usr/bin/atomfil-ai << 'EOF'
#!/bin/bash
# Скрипт запуска Atomfil AI

# Проверяем наличие GTK и WebKit
if ! dpkg -l | grep -q "libwebkit2gtk-4.1"; then
    echo "❌ Требуется установить WebKitGTK:"
    echo "   sudo apt install libwebkit2gtk-4.1"
    exit 1
fi

# Запускаем программу
/usr/lib/atomfil-ai/atomfil-ai-bin "$@"
EOF

chmod +x usr/bin/atomfil-ai

# 7. Создаем файлы DEBIAN
print_step "7. Создание файлов DEBIAN..."

# Создаем файл compat
echo "13" > debian/compat

# control
cat > debian/control << EOF
Source: atomfil-ai
Section: education
Priority: optional
Maintainer: Владимир Филиппов <support@atomfil.ai>
Build-Depends: debhelper (>= 13), g++ (>= 7), pkg-config, libgtk-3-dev, libwebkit2gtk-4.1-dev
Standards-Version: 4.1.3
Homepage: https://atomfil.ai

Package: atomfil-ai
Architecture: amd64
Depends: \${shlibs:Depends}, \${misc:Depends}, libgtk-3-0, libwebkit2gtk-4.1-0
Description: Atomfil AI - Глубокий парсинг знаний
 Программа для глубокого анализа и структурирования знаний.
 Предоставляет инструменты для парсинга, анализа и сохранения
 информации с использованием искусственного интеллекта.
 .
 Особенности:
  * Глубокий парсинг веб-ресурсов
  * Анализ и категоризация информации
  * Создание базы знаний
  * Интеллектуальный поиск
  * Экспорт в различные форматы
EOF

# changelog
cat > debian/changelog << EOF
atomfil-ai (1.0) stable; urgency=medium

  * Первый релиз Atomfil AI Desktop
  * Полная поддержка Debian 12
  * Графический интерфейс на GTK+WebKit
  * Иконки для системного меню

 -- Владимир Филиппов <support@atomfil.ai>  $(date -R)
EOF

# copyright
cat > debian/copyright << EOF
Format: https://www.debian.org/doc/packaging-manuals/copyright-format/1.0/
Upstream-Name: atomfil-ai
Source: https://atomfil.ai

Files: *
Copyright: 2024 Владимир Филиппов
License: GPL-3.0+

Files: debian/*
Copyright: 2024 Владимир Филиппов
License: GPL-3.0+

License: GPL-3.0+
 This program is free software: you can redistribute it and/or modify
 it under the terms of the GNU General Public License as published by
 the Free Software Foundation, either version 3 of the License, or
 (at your option) any later version.
 .
 This program is distributed in the hope that it will be useful,
 but WITHOUT ANY WARRANTY; without even the implied warranty of
 MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
 GNU General Public License for more details.
 .
 You should have received a copy of the GNU General Public License
 along with this program.  If not, see <https://www.gnu.org/licenses/>.
EOF

# rules
cat > debian/rules << 'EOF'
#!/usr/bin/make -f

%:
	dh $@

override_dh_auto_configure:
	# Не требуется

override_dh_auto_build:
	mkdir -p build
	g++ -std=c++11 src/main.cpp \
		$(shell pkg-config --cflags --libs gtk+-3.0 webkit2gtk-4.1) \
		-o build/atomfil-ai-bin

override_dh_auto_install:
	mkdir -p debian/atomfil-ai/usr/lib/atomfil-ai
	cp build/atomfil-ai-bin debian/atomfil-ai/usr/lib/atomfil-ai/
	cp -r usr/* debian/atomfil-ai/usr/
	mkdir -p debian/atomfil-ai/usr/share/icons/hicolor
	cp -r usr/share/icons/hicolor/* debian/atomfil-ai/usr/share/icons/hicolor/
EOF

chmod +x debian/rules

# postinst
cat > debian/postinst << 'EOF'
#!/bin/bash
# postinst script for atomfil-ai

set -e

case "$1" in
    configure)
        # Обновляем кэш иконок
        if [ -x "$(command -v update-desktop-database)" ]; then
            update-desktop-database -q
        fi
        
        if [ -x "$(command -v gtk-update-icon-cache)" ]; then
            gtk-update-icon-cache -q -t -f /usr/share/icons/hicolor || true
        fi
        
        echo "🎉 Atomfil AI успешно установлен!"
        echo "   Запустите из меню: Applications → Education → Atomfil AI"
        echo "   или командой: atomfil-ai"
        ;;
    
    abort-upgrade|abort-remove|abort-deconfigure)
        ;;
    
    *)
        echo "postinst called with unknown argument \`$1'" >&2
        exit 1
        ;;
esac

# dh_installdeb will replace this with shell code automatically
# generated by other debhelper scripts.

#DEBHELPER#

exit 0
EOF

chmod +x debian/postinst

# 8. Компилируем и собираем пакет
print_step "8. Компиляция и сборка DEB пакета..."

# Собираем пакет
dpkg-buildpackage -us -uc -b

# 9. Копируем готовый пакет в домашнюю директорию
print_step "9. Копирование готового пакета..."

cd "$BUILD_DIR"
DEB_FILE=$(find . -name "atomfil-ai_1.0_amd64.deb" -type f)

if [ -f "$DEB_FILE" ]; then
    cp "$DEB_FILE" ~/
    print_success "✅ DEB пакет создан: ~/$(basename $DEB_FILE)"
else
    # Ищем другой возможный файл
    DEB_FILE=$(find . -name "*.deb" -type f | head -1)
    if [ -f "$DEB_FILE" ]; then
        cp "$DEB_FILE" ~/
        print_success "✅ DEB пакет создан: ~/$(basename $DEB_FILE)"
    else
        print_error "❌ Не удалось найти DEB пакет"
        exit 1
    fi
fi

# 10. Инструкция по установке
print_step "10. Инструкция по установке:"

cat << EOF

🎯 УСТАНОВКА:

1. Установите пакет:
   sudo dpkg -i ~/atomfil-ai_1.0_amd64.deb

2. Если возникнут ошибки зависимостей:
   sudo apt-get install -f

3. Запустите программу:
   atomfil-ai
   
   или через меню:
   Applications → Education → Atomfil AI

📁 ФАЙЛЫ ПРОГРАММЫ:
   /usr/bin/atomfil-ai              - Скрипт запуска
   /usr/lib/atomfil-ai/atomfil-ai-bin - Основная программа
   /usr/share/applications/atomfil-ai.desktop - Меню
   /usr/share/icons/hicolor/*/apps/atomfil-ai.png - Иконки

🔧 УДАЛЕНИЕ:
   sudo apt remove atomfil-ai
   sudo apt autoremove

EOF

print_success "🎉 Сборка завершена успешно!"
if [ -f "$DEB_FILE" ]; then
    print_success "📦 Пакет: ~/$(basename $DEB_FILE)"
fi
