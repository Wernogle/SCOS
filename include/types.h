// types.h - Базовые типы данных
// Стандартная библиотека C недоступна в ядре, поэтому определяем типы сами

#ifndef TYPES_H
#define TYPES_H

// === ЦЕЛОЧИСЛЕННЫЕ ТИПЫ ===
// Используем точные размеры вместо int/long (они могут отличаться)

// Беззнаковые (unsigned) - только положительные числа
typedef unsigned char      uint8_t;   // 8 бит:  0 до 255
typedef unsigned short     uint16_t;  // 16 бит: 0 до 65535
typedef unsigned int       uint32_t;  // 32 бит: 0 до 4294967295
typedef unsigned long long uint64_t;  // 64 бит: очень большие числа

// Знаковые (signed) - могут быть отрицательными
typedef signed char        int8_t;    // 8 бит:  -128 до 127
typedef signed short       int16_t;   // 16 бит: -32768 до 32767
typedef signed int         int32_t;   // 32 бит: большие числа
typedef signed long long   int64_t;   // 64 бит: очень большие числа

// === СПЕЦИАЛЬНЫЕ ТИПЫ ===
typedef unsigned long      size_t;    // Размер объектов (sizeof)
typedef long               ssize_t;   // Знаковая версия size_t

// === БУЛЕВЫ ЗНАЧЕНИЯ ===
#define false 0
#define true 1
typedef unsigned char bool;

// === УКАЗАТЕЛИ ===
#define NULL ((void*)0)  // Нулевой указатель (адрес 0x00000000)

#endif // TYPES_H
