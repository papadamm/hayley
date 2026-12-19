#include <stdint.h>
#include "gpio.h"
#include "gpio-i2c.h"
#include "gpio-seq-i2c.c"

void __gpio_i2c_wr_flags(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
                         gpio_i2c_flags_t flags, uint8_t device_address,
                         uint8_t *tx_buf, unsigned int tx_len)
{
  int k;

  if (flags & GPIO_I2C_FLAG_START) {
    i2c_seq_start(scl, sda);
    i2c_seq_out8(scl, sda, device_address);
  }

  for (k = 0; k < tx_len; k++) {
    i2c_seq_out8(scl, sda, tx_buf[k]);
  }

  if (flags & GPIO_I2C_FLAG_STOP) {
    i2c_seq_stop(scl, sda);
  }
}

void __gpio_i2c_rd_flags(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
                         gpio_i2c_flags_t flags, uint8_t device_address,
                         uint8_t *rx_buf, unsigned int rx_len)
{
  int k;

  if (flags & GPIO_I2C_FLAG_START) {
    i2c_seq_start(scl, sda);
    i2c_seq_out8(scl, sda, device_address);
  }

  for (k = 0; k < rx_len; k++) {
    i2c_seq_in8(scl, sda, &rx_buf[k], 1);
  }

  if (flags & GPIO_I2C_FLAG_STOP) {
    i2c_seq_stop(scl, sda);
  }
}
