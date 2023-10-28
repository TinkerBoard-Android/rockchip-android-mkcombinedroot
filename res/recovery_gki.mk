# Rockchip 2022 makefile
# Generate from vendor/rockchip/gki/modular_kernel/configs/recovery_modules.load

BOARD_RECOVERY_KERNEL_MODULES_LOAD := $(strip $(shell cat $(KERNEL_GKI_DIR)/res/vendor_ramdisk_modules.load))
ifndef BOARD_RECOVERY_KERNEL_MODULES_LOAD
$(error SoC load file not found, GKI is not support for $(TARGET_BOARD_PLATFORM) now)
endif

BOARD_RECOVERY_KERNEL_MODULES := $(addprefix $(KERNEL_DRIVERS_PATH)/, $(notdir $(BOARD_RECOVERY_KERNEL_MODULES_LOAD)))
