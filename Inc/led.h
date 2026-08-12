#ifndef LED_H
#define LED_H

#include <stdint.h>
#include <stdbool.h>

#define NUM_LEDS 4

#define GREEN  12
#define ORANGE 13
#define RED    14
#define BLUE   15

#define PERIOD_1S 1U
#define PERIOD_2S 2U
#define PERIOD_3S 3U
#define PERIOD_4S 4U

#define CURRENTLY_ON  true
#define CURRENTLY_OFF false

#define RCC_AHB1ENR_ADDR 0x40023830U
#define GPIOD_MODER_ADDR 0x40020C00U
#define GPIOD_ODR_ADDR   0x40020C14U

typedef struct {
    uint8_t color;
    uint16_t period;
    bool status;
    uint16_t period_count;
 } LED_t;

void enable_gpio_d_clock(void);
void set_gpio_d_pins_output_mode(void);
void turn_on_all_leds(void);
void flip_led(uint8_t led_bit_position);

#endif