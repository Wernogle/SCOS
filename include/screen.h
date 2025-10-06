#ifndef SCREEN_H
#define SCREEN_H

#include "types.h"

void screen_init(void);
void screen_write(const char* str, uint32_t row,uint32_t col);
void screen_clear(void);
#endif // !SCRE
