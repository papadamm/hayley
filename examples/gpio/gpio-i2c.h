#ifndef __GPIO_I2C_H__
#define __GPIO_I2C_H__

#include <stdint.h>
#include "gpio.h"

typedef enum { GPIO_I2C_FLAG_START = (1 << 0),
               GPIO_I2C_FLAG_STOP = (1 << 1) } gpio_i2c_flags_t;

int __gpio_i2c_wr_flags(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
                        gpio_i2c_flags_t flags, uint8_t device_address,
                        uint8_t *tx_buf, unsigned int tx_len);

int __gpio_i2c_rd_flags(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
                        gpio_i2c_flags_t flags, uint8_t device_address,
                        uint8_t *rx_buf, unsigned int rx_len);

static inline int
gpio_i2c_wr(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
	    uint8_t device_address, uint8_t *tx_buf, unsigned int tx_len)
{
  return __gpio_i2c_wr_flags(scl, sda,
                             GPIO_I2C_FLAG_START | GPIO_I2C_FLAG_STOP,
                             device_address, tx_buf, tx_len);
}

static inline int
gpio_i2c_rd(const gpio_port_pin_t scl, const gpio_port_pin_t sda,
	    uint8_t device_address, uint8_t *rx_buf, unsigned int rx_len)
{
  return __gpio_i2c_rd_flags(scl, sda,
                                  GPIO_I2C_FLAG_START | GPIO_I2C_FLAG_STOP,
                                  device_address, rx_buf, rx_len);
}

#endif /* __GPIO_I2C_H__ */
