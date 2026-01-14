#!/bin/bash
# Скрипт создания HTML файла

echo "Создание файла atomfil_full.html..."
echo "Вставьте ваш код. После вставки нажмите Ctrl+D"

cat > atomfil_full.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Atomfil AI v0.1 - Глубокий парсинг знаний</title>
    <style>
        /* ========== КОСМИЧЕСКАЯ ТЕМА ========== */
        :root {
            --space-black: #0a0e17;
            --space-blue: #1a1f38;
            --neon-blue: #00e0ff;
            --neon-purple: #9d4edd;
            --star-yellow: #ffd700;
            --planet-orange: #ff6b35;
            --text-light: #e6f7ff;
            --text-dim: #a0c8e6;
            --success-neon: #00ff9d;
            --warning-neon: #ffaa00;
            --error-neon: #ff2e63;
            --ai-green: #00ffaa;
            --ai-purple: #b967ff;
            --card-bg: rgba(26, 31, 56, 0.7);
            --border-glow: rgba(0, 224, 255, 0.3);
        }

        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, Oxygen, Ubuntu, sans-serif;
        }

        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700&display=swap');

        body {
            background: var(--space-black);
            color: var(--text-light);
            min-height: 100vh;
            padding: 20px;
            position: relative;
            overflow-x: hidden;
        }

        /* Космический фон */
        body::before {
            content: '';
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background: 
                radial-gradient(circle at 20% 30%, rgba(157, 78, 221, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 80% 70%, rgba(0, 224, 255, 0.15) 0%, transparent 50%),
                radial-gradient(circle at 40% 80%, rgba(255, 107, 53, 0.1) 0%, transparent 50%);
            z-index: -1;
            animation: spaceShift 30s infinite alternate ease-in-out;
        }

        @keyframes spaceShift {
            0% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(-10px, 10px) scale(1.02); }
            100% { transform: translate(10px, -10px) scale(1); }
        }
EOF

echo ""
echo "❌ ВНИМАНИЕ: Этот скрипт создал только начало файла."
echo ""
echo "📝 ДЕЛАЙТЕ ТАК:"
echo "1. Скопируйте ВЕСЬ ваш код из браузера:"
echo "   - Откройте ваш Atomfil AI в браузере"
echo "   - Нажмите Ctrl+U (просмотр исходного кода)"
echo "   - Скопируйте ВСЕ от <!DOCTYPE до </html>"
echo ""
echo "2. Создайте файл вручную:"
echo "   nano atomfil_full.html"
echo "   (вставьте весь код, сохраните)"
echo ""
echo "3. Запустите компиляцию:"
echo "   ./compile.sh"