; boot.asm - Загрузчик ядра
; Этот файл написан на Assembly, потому что C ещё не может работать на этом этапе

; === MULTIBOOT HEADER ===
; GRUB (загрузчик) ищет эту "магическую" структуру, чтобы понять что это ОС
MBOOT_MAGIC     equ 0x1BADB002          ; Магическое число для GRUB
MBOOT_FLAGS     equ 0x00000003          ; Флаги: выровнять модули и передать карту памяти
MBOOT_CHECKSUM  equ -(MBOOT_MAGIC + MBOOT_FLAGS)  ; Контрольная сумма (должна быть 0)

; Секция .multiboot должна быть в начале исполняемого файла
section .multiboot
align 4
    dd MBOOT_MAGIC      ; Записываем магическое число
    dd MBOOT_FLAGS      ; Записываем флаги
    dd MBOOT_CHECKSUM   ; Записываем контрольную сумму

; === СТЕК ===
; C нужен стек для работы (локальные переменные, вызовы функций)
; Выделяем 16 КБ для стека
section .bss
align 16
stack_bottom:
    resb 16384          ; Резервируем 16 КБ (16384 байта)
stack_top:              ; Вершина стека (стек растёт вниз!)

; === КОД ===
section .text
global _start           ; Делаем _start видимым для линковщика
extern kernel_main      ; Говорим что kernel_main находится в другом файле (kernel.c)

_start:
    ; 1. Настраиваем стек
    mov esp, stack_top  ; ESP = Stack Pointer (указатель на вершину стека)
                        ; Без этого C код не сможет работать!

    ; 2. Вызываем функцию kernel_main из kernel.c
    call kernel_main    ; Передаём управление в C код

    ; 3. Если kernel_main вернётся (не должно случиться), зависаем
    cli                 ; Clear Interrupts - отключаем прерывания
.hang:
    hlt                 ; Halt - останавливаем CPU до следующего прерывания
    jmp .hang           ; Бесконечный цикл (на всякий случай)
