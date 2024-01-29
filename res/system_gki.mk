# Rockchip 2022 makefile
# Generate from vendor/rockchip/gki/modular_kernel/configs/vendor_modules.load

BOARD_SYSTEM_KERNEL_MODULES_LOAD := $(strip $(shell cat kernel/prebuilts/6.1/arm64/modules.load))

