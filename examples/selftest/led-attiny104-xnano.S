#ifdef ATTINY104_XNANO
  .global led_setup
  .type led_setup, %function
led_setup:
  sbi 0x01, 5 /* set DDRA5 in DDRA register to configure PA5 as output */
  ret

  .global led_off
  .type led_off, %function
led_off:
  sbi 0x02, 5 /* set PORTA5 in PORTA register to drive PA5 high */
  ret

  .global led_on
  .type led_on, %function
led_on:
  cbi 0x02, 5 /* clear PORTA5 in PORTA register to keep PA5 low (LED on) */
  ret
#endif
