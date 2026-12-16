#ifdef ARDUINO_NANO_EVERY /* USART code for Arduino Nano Every (PB04, PB05) */
#define USART_REG(n) (0x860 + (n)) /* USART3 */

  .global uart_setup
  .type uart_setup, %function
uart_setup:
  /* Set baud rate to 9600 bps (unconfigured parent clocks) */
  ldi r18, 0x04
  sts USART_REG(0x09), r18 /* BAUD[15:8] */
  ldi r18, 0x60
  sts USART_REG(0x08), r18 /* BAUD[7:0] */

  /* Set frame format and mode: Async, Parity Disabled, 1 Stop bit, 8-bit */
  ldi r18, 0x03
  sts USART_REG(0x07), r18 /* CTRLC */

  /* Setup UART configuration register in PORTMUX */
  ldi r18, 0x1 << 6 /* USART3[1:0] = 0x1 ALT PB[5:4] */
  sts 0x05e2, r18 /* PORTMUX.USARTROUTEA */

  /* Set bit 4 in PORTB.DIRSET to configure PB04 as output (TX0) */
  ldi r18, 1 << 4 /* bit 4 from PB04 */
  sts 0x0421, r18 /* PORTB.DIRSET */

  /* PB05 is assumed to be configured as input after reset (RX0) */

  /* Enable receiver and transmitter */
  ldi r18, 0xc0
  sts USART_REG(0x06), r18 /* CTRLB */
  ret

  .global uart_tx
  .type uart_tx, %function
uart_tx:
  /* Wait for empty transmit buffer */
  lds r18, USART_REG(0x04) /* STATUS */
  sbrs r18, 5 /* bit 5: DREIF (wait until bit is one) */
  rjmp uart_tx

  /* Put data into buffer, sends the data */
  sts USART_REG(0x02), r24 /* TXDATAL DATA[7:0] */
  ret

  .global uart_rx
  .type uart_rx, %function
uart_rx:
  clr r24

  /* Read out if unread data is available */
  lds r18, USART_REG(0x04) /* STATUS */
  sbrc r18, 7 /* bit 7: RXCIF */
  lds r24, USART_REG(0x00) /* RXDATAL DATA[7:0] */
  ret

  .global uart_rx_available
  .type uart_rx_available, %function
uart_rx_available:
  clr r24
  clr r25 /* Return 16-bit integer */

  /* Set return value if unread data is available */
  lds r18, USART_REG(0x04) /* STATUS */
  sbrc r18, 7 /* bit 7: RXCIF */
  ori r24, 1
  ret
#endif
