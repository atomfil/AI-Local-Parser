#!/bin/bash
# ================================================
# 🎯 Простой создатель DEB пакета Atomfil AI
# ================================================

echo "🎯 Создание простого DEB пакета Atomfil AI..."

# Создаем структуру
mkdir -p ~/atomfil-deb/DEBIAN
mkdir -p ~/atomfil-deb/usr/bin
mkdir -p ~/atomfil-deb/usr/share/applications
mkdir -p ~/atomfil-deb/usr/share/icons/hicolor/128x128/apps

# Создаем control файл
cat > ~/atomfil-deb/DEBIAN/control << EOF
Package: atomfil-ai
Version: 1.0
Section: education
Priority: optional
Architecture: amd64
Depends: libgtk-3-0, libwebkit2gtk-4.1-0
Maintainer: Владимир Филиппов <support@atomfil.ai>
Description: Atomfil AI - Глубокий парсинг знаний
 Программа для анализа и структурирования знаний.
EOF

# Создаем простую программу
cat > ~/atomfil-deb/usr/bin/atomfil-ai << 'EOF'
#!/bin/bash
# Простой запуск HTML файла в браузере

HTML_FILE="$HOME/atomfil_full.html"

if [ ! -f "$HTML_FILE" ]; then
    # Создаем простой HTML если файла нет
    cat > "$HTML_FILE" << HTMLEND
<!DOCTYPE html>
<html>
<head><title>Atomfil AI</title></head>
<body>
<h1>🚀 Atomfil AI Desktop v1.0</h1>
<p>Запущен через DEB пакет!</p>
</body>
</html>
HTMLEND
fi

# Открываем в браузере по умолчанию
xdg-open "$HTML_FILE"
EOF

chmod +x ~/atomfil-deb/usr/bin/atomfil-ai

# Создаем .desktop файл
cat > ~/atomfil-deb/usr/share/applications/atomfil-ai.desktop << EOF
[Desktop Entry]
Version=1.0
Type=Application
Name=Atomfil AI
Comment=Глубокий парсинг знаний
Exec=atomfil-ai
Icon=atomfil-ai
Terminal=false
Categories=Education;
EOF

# Создаем простую иконку (базовый PNG)
echo "iVBORw0KGgoAAAANSUhEUgAAAIAAAACACAYAAADDPmHLAAAABHNCSVQICAgIfAhkiAAAAAlwSFlzAAAN1wAADdcBQiibeAAAABl0RVh0U29mdHdhcmUAd3d3Lmlua3NjYXBlLm9yZ5vuPBoAAAzcSURBVHic7Z17cFTVHcc/59zd3WQ3bza8H4QQhKCAAoGoQH0iWnRAxupYRZ3OTLs67UxHO/Zhp6PV1tfaOraM4zit41hbqdo6rT9abW2rVqVWHygWClJAgcQE8gohj+Tu7r13T/+4u8lmc7PZzWN3w37+ms2e8zv3fM/5nu95n3PP3iBISEhISEhISEhISEhISEhISEhISEhISEjIG4KzLUChIEQZQvwExA1g3gg8C2Y7oIv+U40ADHAGxHQQ/wPmFSAvA9NkfyX51xRJyBoQlRgZxAGzC0w/SKXngLhoTjXLQFwNxKkrbWF9R0v6C62gVB5ZqKlcST0KxAgwlqMuwJ6tH4No2J0/0fr4TZns