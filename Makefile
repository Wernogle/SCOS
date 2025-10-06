# Makefile - автоматизация сборки проекта
# make - компилирует проект
# make run - компилирует и запускает в QEMU
# make clean - удаляет все собранные файлы

# === ИНСТРУМЕНТЫ ===
AS = nasm           # Ассемблер для .asm файлов
CC = gcc            # Компилятор C
LD = ld             # Линковщик (объединяет .o файлы)

# === ФЛАГИ КОМПИЛЯЦИИ ===
# -m32              : компилировать для 32-битной архитектуры
# -nostdlib         : не использовать стандартную библиотеку C (её нет в ядре!)
# -nostdinc         : не использовать стандартные заголовки
# -fno-builtin      : не использовать встроенные функции (printf, memcpy и т.д.)
# -fno-stack-protector : отключить защиту стека (она нужна только в обычных программах)
# -nostartfiles     : не использовать стандартные стартовые файлы
# -nodefaultlibs    : не линковать стандартные библиотеки
# -Wall             : показывать все предупреждения
# -Wextra           : ещё больше предупреждений
# -Werror           : считать предупреждения ошибками
# -c                : только компилировать, не линковать
CFLAGS = -m32 -std=c11 -nostdlib -nostdinc -fno-builtin -fno-stack-protector \
         -nostartfiles -nodefaultlibs -Wall -Wextra -Werror -c

# Флаги линковщика
# -T linker.ld      : использовать наш скрипт линковщика
# -m elf_i386       : выходной формат 32-битный ELF
LDFLAGS = -T linker.ld -m elf_i386

# Флаги ассемблера
# -f elf32          : формат выходного файла 32-битный ELF
ASFLAGS = -f elf32

# === ФАЙЛЫ ===
# Находим все .c файлы в проекте
SOURCES_C = $(wildcard kernel/*.c drivers/*.c)

# Находим все .asm файлы
SOURCES_ASM = $(wildcard boot/*.asm)

# Преобразуем список .c в список .o (объектные файлы)
# kernel/kernel.c -> kernel/kernel.o
OBJECTS = $(SOURCES_C:.c=.o) $(SOURCES_ASM:.asm=.o)

# === ПРАВИЛА СБОРКИ ===

# Главная цель - собрать myos.bin
all: myos.bin
	@echo "========================================="
	@echo "Сборка завершена! Файл: myos.bin"
	@echo "Запустить: make run"
	@echo "========================================="

# Линковка: объединяем все .o файлы в один исполняемый файл
myos.bin: $(OBJECTS)
	@echo "Линковка..."
	$(LD) $(LDFLAGS) -o $@ $^

# Правило для компиляции .c файлов в .o
%.o: %.c
	@echo "Компиляция $<..."
	$(CC) $(CFLAGS) -I include $< -o $@

# Правило для ассемблирования .asm файлов в .o
%.o: %.asm
	@echo "Ассемблирование $<..."
	$(AS) $(ASFLAGS) $< -o $@

# Запуск в QEMU (эмулятор)
# -kernel myos.bin  : загрузить наш файл как ядро
# -serial stdio     : вывод serial порта в терминал (для отладки)
run: myos.bin
	@echo "Запуск в QEMU..."
	qemu-system-i386 -kernel myos.bin -serial stdio

# Очистка - удаляем все сгенерированные файлы
clean:
	@echo "Очистка..."
	rm -f boot/*.o kernel/*.o drivers/*.o
	rm -f myos.bin
	@echo "Готово!"

# .PHONY говорит make что это не файлы, а команды
.PHONY: all clean run
