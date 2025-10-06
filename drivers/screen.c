// screen.c - Драйвер VGA текстового режима
// Отвечает за вывод текста на экран

#include "screen.h"

// === VGA ПАМЯТЬ ===
#define VGA_MEMORY 0xB8000
#define VGA_WIDTH 80
#define VGA_HEIGHT 25

// Цвета VGA
enum vga_color {
    VGA_COLOR_BLACK = 0,
    VGA_COLOR_BLUE = 1,
    VGA_COLOR_GREEN = 2,
    VGA_COLOR_CYAN = 3,
    VGA_COLOR_RED = 4,
    VGA_COLOR_MAGENTA = 5,
    VGA_COLOR_BROWN = 6,
    VGA_COLOR_LIGHT_GREY = 7,
    VGA_COLOR_DARK_GREY = 8,
    VGA_COLOR_LIGHT_BLUE = 9,
    VGA_COLOR_LIGHT_GREEN = 10,
    VGA_COLOR_LIGHT_CYAN = 11,
    VGA_COLOR_LIGHT_RED = 12,
    VGA_COLOR_LIGHT_MAGENTA = 13,
    VGA_COLOR_LIGHT_BROWN = 14,
    VGA_COLOR_WHITE = 15,
};

// === ВНУТРЕННИЕ ФУНКЦИИ ===
// static = функция видна только в этом файле

// Создание байта цвета (4 бита фон + 4 бита текст)
static inline uint8_t vga_entry_color(enum vga_color fg, enum vga_color bg) {
    return fg | (bg << 4);
}

// Создание VGA записи (символ + цвет)
static inline uint16_t vga_entry(unsigned char c, uint8_t color) {
    return (uint16_t) c | ((uint16_t) color << 8);
}

// === ПУБЛИЧНЫЕ ФУНКЦИИ ===

// Инициализация - просто очищаем экран
void screen_init(void) {
    screen_clear();
}

// Очистка экрана
void screen_clear(void) {
    uint16_t* video_memory = (uint16_t*) VGA_MEMORY;
    uint8_t color = vga_entry_color(VGA_COLOR_LIGHT_GREY, VGA_COLOR_WHITE);
    
    for (uint32_t i = 0; i < VGA_WIDTH * VGA_HEIGHT; i++) {
        video_memory[i] = vga_entry('/', color);
    }
}

// Вывод строки на экран
void screen_write(const char* str, uint32_t row, uint32_t col) {
    uint16_t* video_memory = (uint16_t*) VGA_MEMORY;
    uint8_t color = vga_entry_color(VGA_COLOR_BLACK, VGA_COLOR_LIGHT_GREY);
    
    uint32_t index = row * VGA_WIDTH + col;
    
    for (uint32_t i = 0; str[i] != '\0'; i++) {
        video_memory[index + i] = vga_entry(str[i], color);
    }
}
