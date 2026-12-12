#ifdef PIXHAWK_6C_STM32H743 /* LED code for PIXHAWK_6C_STM32H743 */
  .syntax unified

  .global led_setup
  .type led_setup, %function
led_setup:
  /* setup RCC_APB4ENR to enable clocks to GPIOD */
  /* configure GPIOD_MODER, clear/set PD10 and PD11 using GPIOD_BSRR */

  ldr r0, =0x00000008 /* GPIODEN = 1 */
  ldr r2, =0x580244e0 /* RCC_AHB4ENR */
  str r0, [r2]

  ldr r0, =0x00000c00 /* turn off LEDs by configuring PD10 + PD11 high */
  ldr r2, =0x58020c18 /* GPIOD_BSRR */
  str r0, [r2]

  ldr r0, =0x00500000 /* MODER10/11[1:0] = General purpose output mode */
  ldr r2, =0x58020c00 /* GPIOD_MODER */
  str r0, [r2]
  bx lr

  .global led_off
  .type led_off, %function
led_off:
  ldr r0, =0x00000c00 /* turn off LEDs by configuring PD10 + PD11 high */
  ldr r2, =0x58020c18 /* GPIOD_BSRR */
  str r0, [r2]
  bx lr

  .global led_on
  .type led_on, %function
led_on:
  ldr r0, =0x0c000000 /* turn on the LEDs by configuring PD10 + PD11 low */
  ldr r2, =0x58020c18 /* GPIOD_BSRR */
  str r0, [r2]
  bx lr
#endif
