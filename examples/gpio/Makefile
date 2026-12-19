HL :=
$(if $(shell echo $(HL)),, $(error Unable to parse HL environment variable))

CROSS_COMPILE := $(shell $(HL) get-cross-compile)
CFLAGS := $(shell $(HL) get-cflags) $(shell $(HL) get-extra-flags)
ASMFLAGS := $(shell $(HL) get-asmflags) $(shell $(HL) get-extra-flags)
LDFLAGS := $(shell $(HL) get-ldflags)
OBJ := main.o gpio-ch32v.o gpio-stm32h7.o gpio-stm32f1.o gpio-i2c.o

%.o: %.S
	$(CROSS_COMPILE)gcc $(ASMFLAGS) -c -x assembler-with-cpp $< -o $@
%.o: %.c
	$(CROSS_COMPILE)gcc $(CFLAGS) -Wall -c $< -o $@

.PHONY: file.hex
default: file.hex
clean:
	rm -f $(OBJ) file.hex

file.hex: $(OBJ)
	$(HL) link $^ $(LDFLAGS) > $@

