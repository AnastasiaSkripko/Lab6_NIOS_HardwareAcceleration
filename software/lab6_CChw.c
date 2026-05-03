/*
 * Lab6_source_CChw.c
 *
 *  Created on: 8 апр. 2026 г.
 *      Author: anast
 */
#include <stdio.h>
#include "system.h"
#include "altera_avalon_pio_regs.h"
#include <time.h>
#include <unistd.h>
#include <sys/alt_timestamp.h>

int main () {
	int led, in_a, in_b;
	alt_u32 num_ticks = 0;
	alt_u32 time1, time2, timer_overhead;

	if (alt_timestamp_start() < 0)
		printf("Проблема инициализации таймера \n");
	else {
		printf("Процессор Nios II запущен! \n");
		printf("Частота работы процессора - CPU clock (Гц): %u \n", (unsigned int)alt_timestamp_freq());
	}
	IOWR_ALTERA_AVALON_PIO_DATA(LED_BASE, 0x00);

	in_a = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAA_BASE);
	in_b = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAB_BASE);
	while (1) {
		if (in_a != IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAA_BASE) || in_b != IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAB_BASE)) {
			in_a = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAA_BASE);
			in_b = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAB_BASE);

			time1 = alt_timestamp();
			time2 = alt_timestamp();
			timer_overhead = time2 - time1;

			time1 = alt_timestamp();

			// Запись данных в пользовательский модуль
			IOWR_ALTERA_AVALON_PIO_DATA(CC_POWER_0_BASE + 0, in_a); // in_a в регистр 0
			IOWR_ALTERA_AVALON_PIO_DATA(CC_POWER_0_BASE + 4, in_b); // in_b в регистр 1 (offset 4 байта)

			// Считывание результата
			led = IORD_ALTERA_AVALON_PIO_DATA(CC_POWER_0_BASE + 8);  // результат в регистр 2 (offset 8 байт)

			time2 = alt_timestamp();
			num_ticks = time2 - time1 - timer_overhead;

			IOWR_ALTERA_AVALON_PIO_DATA(LED_BASE, led);

			printf("DataA=%2d DataB=%2d Result=%4u Ticks=%u\n",
					in_a, in_b, (unsigned int)led, (unsigned int)num_ticks);
			usleep(500000);
		}
	}
	return 0;
}






