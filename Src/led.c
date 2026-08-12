#include "led.h"

uint32_t volatile *const pRCC_AHB1ENR = (uint32_t*)RCC_AHB1ENR_ADDR;
uint32_t volatile *const pGPIOD_MODER = (uint32_t*)GPIOD_MODER_ADDR;
uint32_t volatile *const pGPIOD_ODR = (uint32_t*)GPIOD_ODR_ADDR;

void enable_gpio_d_clock(void){
    *pRCC_AHB1ENR |= (1 << 3);
}

void set_gpio_d_pins_output_mode(void){
    *pGPIOD_MODER &= ~(0xFFU << 24);
    *pGPIOD_MODER |= (0x55 << 24);
}

void turn_on_all_leds(void){
    *pGPIOD_ODR |= (0xF << 12);
}

void flip_led(uint8_t led_bit_position){
    *pGPIOD_ODR ^= (1 << led_bit_position);
}