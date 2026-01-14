#include <gtk/gtk.h>
#include <webkit2/webkit2.h>
#include <iostream>
#include <fstream>
#include <string>

// Функция для чтения HTML файла
std::string read_html_file(const std::string& filename) {
    std::ifstream file(filename);
    if (!file.is_open()) {
        std::cerr << "❌ Ошибка: не могу открыть файл " << filename << std::endl;
        return "<html><body><h1>Ошибка: файл не найден</h1></body></html>";
    }
    
    std::string content((std::istreambuf_iterator<char>(file)),
                        std::istreambuf_iterator<char>());
    
    std::cout << "✅ Файл " << filename << " загружен (" 
              << content.length() << " байт)" << std::endl;
    
    return content;
}

int main(int argc, char* argv[]) {
    std::cout << "==========================================" << std::endl;
    std::cout << "🚀 Atomfil AI v1.0 Desktop - Полная версия" << std::endl;
    std::cout << "==========================================" << std::endl;
    
    // Проверяем наличие HTML файла
    const char* html_file = "atomfil_full.html";
    std::ifstream test_file(html_file);
    if (!test_file.is_open()) {
        std::cout << "❌ Файл " << html_file << " не найден!" << std::endl;
        std::cout << "📝 Создайте файл atomfil_full.html с вашим кодом" << std::endl;
        return 1;
    }
    test_file.close();
    
    // Инициализация GTK
    gtk_init(&argc, &argv);
    
    // Создаем главное окно
    GtkWidget* window = gtk_window_new(GTK_WINDOW_TOPLEVEL);
    gtk_window_set_title(GTK_WINDOW(window), "Atomfil AI v1.0 - Глубокий парсинг знаний");
    gtk_window_set_default_size(GTK_WINDOW(window), 1400, 900);
    gtk_window_set_position(GTK_WINDOW(window), GTK_WIN_POS_CENTER);
    
    // Создаем WebView
    WebKitWebView* webview = WEBKIT_WEB_VIEW(webkit_web_view_new());
    
    // Загружаем HTML из файла
    std::string html_content = read_html_file(html_file);
    webkit_web_view_load_html(webview, html_content.c_str(), NULL);
    
    // Добавляем WebView в окно
    gtk_container_add(GTK_CONTAINER(window), GTK_WIDGET(webview));
    
    // Обработчик закрытия окна
    g_signal_connect(window, "destroy", G_CALLBACK(gtk_main_quit), NULL);
    
    // Показываем окно
    gtk_widget_show_all(window);
    
    std::cout << "✅ Программа запущена" << std::endl;
    std::cout << "💡 Закройте окно для завершения" << std::endl;
    
    // Запускаем главный цикл
    gtk_main();
    
    std::cout << "👋 Atomfil AI завершен" << std::endl;
    return 0;
}