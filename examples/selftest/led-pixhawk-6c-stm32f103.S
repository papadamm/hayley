#ifdef PIXHAWK_6C_STM32F103 /* LED code for PIXHAWK_6C_STM32F103 */
  .syntax unified

  .global led_setup
  .type led_setup, %function
led_setup:
  /* setup RCC_AP24ENR to enable clocks to GPIOB */
  /* configure GPIOB_CRH, clear/set PB14 and PB15 using GPIOB_BSRR */

  ldr r0, =0x00000008 /* GPIOBEN = 1 */
  ldr r2, =0x40021018 /* RCC_APB2ENR */
  str r0, [r2]

  ldr r0, =0x0000c000 /* turn off LEDs by configuring PB14 + PB15 high */
  ldr r2, =0x40010c10 /* GPIOB_BSRR */
  str r0, [r2]

  ldr r0, =0x11444444 /* CNF/MODE = General purpose output mode */
  ldr r2, =0x40010c04 /* GPIOB_CRH */
  str r0, [r2]
  bx lr

  .global led_off
  .type led_off, %function
led_off:
  ldr r0, =0x0000c000 /* turn off LEDs by configuring PB14 + PB15 high */
  ldr r2, =0x40010c10 /* GPIOB_BSRR */
  str r0, [r2]
  bx lr

  .global led_on
  .type led_on, %function
led_on:
  ldr r0, =0xc0000000 /* turn on the LEDs by configuring PB14 + PB15 low */
  ldr r2, =0x40010c10 /* GPIOB_BSRR */
  str r0, [r2]
  bx lr
#endif
