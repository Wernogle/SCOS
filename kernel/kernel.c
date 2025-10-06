// kernel.c - Главный файл ядра
// Минимальное ядро - инициализация и запуск

#include "types.h"
#include "screen.h"

// === ГЛАВНАЯ ФУНКЦИЯ ЯДРА ===
void kernel_main(void) {
    // 1. Инициализируем драйверы
    screen_init();
    
    // 2. Выводим приветствие
    
    screen_write("|____SCOS____|", 12, 36);
    screen_write("|____________|", 13, 36);
    screen_write("|_Shin.0.0.1_|", 14, 36);
    //screen_write("-------------", 15, 36);
    // 3. Бесконечный цикл - ядро не должно завершаться
    while (1) {
        __asm__ volatile ("hlt");
    }
}
