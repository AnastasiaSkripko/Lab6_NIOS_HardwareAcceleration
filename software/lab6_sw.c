#include <stdio.h>
#include "system.h"
#include "altera_avalon_pio_regs.h"
#include <unistd.h>
#include <sys/alt_timestamp.h>
#include "sys/alt_stdio.h"

int main () {
	int led, in_a, in_b;
	int prev_a, prev_b;  // добавляем переменные для хранения предыдущих значений
	alt_u32 num_ticks = 0;
	alt_u32 time1, time2, timer_overhead = 0;

	if (alt_timestamp_start() < 0)
		printf("Проблема инициализации таймера \n");
	else {
		printf("Процессор Nios II запущен! \n");
		printf("Частота работы процессора - CPU clock (Гц): %u \n", (unsigned int)alt_timestamp_freq());
	}

	// Измеряем overhead
	time1 = alt_timestamp();
	time2 = alt_timestamp();
	timer_overhead = time2 - time1;

	IOWR_ALTERA_AVALON_PIO_DATA(LED_BASE, 0x00);

	// Начальное чтение
	prev_a = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAA_BASE);
	prev_b = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAB_BASE);

	while (1) {
		// Читаем текущие значения
		in_a = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAA_BASE);
		in_b = IORD_ALTERA_AVALON_PIO_DATA(PIO_DATAB_BASE);

		if (in_a != prev_a || in_b != prev_b) {
			prev_a = in_a;
			prev_b = in_b;

			time1 = alt_timestamp();
			led = (in_a * (in_b + in_b));
			time2 = alt_timestamp();

			num_ticks = time2 - time1 - timer_overhead;

			IOWR_ALTERA_AVALON_PIO_DATA(LED_BASE, led);

			printf("DataA=%2d DataB=%2d Result=%4u Ticks=%u\n",
					in_a, in_b, (unsigned int)led, (unsigned int)num_ticks);
		}
		usleep(10000);
	}
	return 0;
}
