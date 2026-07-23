PROFILE ?= debug
TARGET  := thumbv4t-none-eabi
ELF     := target/$(TARGET)/$(PROFILE)/GBA_TEST
ROM     := target/$(TARGET)/$(PROFILE)/GBA_TEST.gba

.PHONY: build rom clean

build:
	cargo build $(if $(filter release,$(PROFILE)),--release,)

rom: build
	arm-none-eabi-objcopy -O binary $(ELF) $(ROM)
	$(HOME)/.cargo/bin/gbafix -p -tGBATEST -cTEST -mRS $(ROM)

clean:
	cargo clean
