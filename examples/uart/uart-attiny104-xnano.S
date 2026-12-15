#ifdef ATTINY104_XNANO
#define BRR_VALUE 416 /* 1200 bps (assumes 8MHz divided by 1) */

/* At a first glace this USART looks somewhat similar to ATMEGA328P  */
/* However in practice:                                              */
/* - The OSCCAL value on the ATTINY104 might need calibrarion        */
/* - When enabling the USART an unexpected character gets sent out   */
/* Select a low BPS, keep fingers crossed and hope for stars aligned */

  .global uart_setup
  .type uart_setup, %function
uart_setup:
  /* Turn off UART sleep mode */
  in r18, 0x35 /* PRR */
  cbr r18, (1 << 2) /* bit 2: PRUSART0 */
  out 0x35, r18 /* PRR */

  /* Setup CCP, CLKPSR and OSCCAL with factory software defaults */
  ldi r18, 0xd8
  out 0x3c, r18 /* CCP */
  out 0x36, r17 /* CLKPSR */
#if 0
  ldi r18, 0x75
  out 0x39, r18 /* OSCCAL */
#endif

  /* Initial baud rate to double than target to generate zero stop bit */
  ldi r18, (BRR_VALUE * 2) >> 8
  out 0x0a, r18 /* UBRRnH */
  ldi r18, (BRR_VALUE * 2) & 0xff
  out 0x09, r18 /* UBRRnL */

  /* Enable receiver and transmitter */
  ldi r18, 0x18
  out 0x0d, r18 /* UCSRnB */

  /* Set frame format: Async, No parity, 1 stop bit, 8 data bits */
  ldi r18, 0x06
  out 0x0c, r18 /* UCSRnC */

  /* Clear TXC0 */
  out 0x0e, r17 /* UCSRnA */

  /* Send all zeroes character first for break / framing error */
  ldi r18, 0x00
  out 0x08, r18 /* UDRn */

uart_wait:
  /* Wait for transmit complete */
  in r18, 0x0e /* UCSRnA */
  sbrs r18, 6 /* bit 6: TXC0 */
  rjmp uart_wait

  /* Set baud rate to target value */
  ldi r18, BRR_VALUE >> 8
  out 0x0a, r18 /* UBRRnH */
  ldi r18, BRR_VALUE & 0xff
  out 0x09, r18 /* UBRRnL */
  ret

  .global uart_tx
  .type uart_tx, %function
uart_tx:
  /* Wait for empty transmit buffer */
  sbis 0x0e, 5 /* UCSRnA, bit 5: UDREn */
  rjmp uart_tx

  /* Put data into buffer, sends the data */
  out 0x08, r24 /* UDRn */
  ret

  .global uart_rx
  .type uart_rx, %function
uart_rx:
  clr r24
  /* Read out if unread data is available */
  sbic 0x0e, 7 /* UCSRnA, bit 7: RXCn */
  in r24, 0x08 /* UDRn */
  ret

  .global uart_rx_available
  .type uart_rx_available, %function
uart_rx_available:
  clr r24
  clr r25 /* Return 16-bit integer */
  sbic 0x0e, 7 /* UCSRnA, bit 7: RXCn */
  ori r24, 1
  ret
#endif
