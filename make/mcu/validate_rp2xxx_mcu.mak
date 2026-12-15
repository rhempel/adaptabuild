# ----------------------------------------------------------------------------
# validate_rp2xxx_mcu.mak - master list of rp2xxx variants
#
# NOTE: This file is included by validate_mcu.mak - do not include from
#       your makefile!
# ----------------------------------------------------------------------------

RP2040_LIST := $(foreach _x_,2040,rp$(_x_))
RP2350_LIST := $(foreach _x_,2350,rp$(_x_))

MCU_LIST := $(RP2040_LIST)
MCU_LIST += $(RP2350_LIST)

ifeq ($(filter $(MCU),$(MCU_LIST)),$(MCU))

    # The pico-sdk has a multi-level linker script system that should be
    # used as-is if possible. We need to add paths to those scripts as well
    # as the project level linker script to allow overrides if needed.
    #
    # NOTE: The MCU_LDSCRIPT_PATH has MCU specific additions as well!
    #
    MCU_LDSCRIPT_PATH := $(SRC_PATH)/third_party/pico-sdk/src/rp2_common/pico_standard_link/script_include

    # Pick the right MCU_VARIANT

    ifeq ($(filter $(MCU),$(RP2040_LIST)),$(MCU))
        MCU_VARIANT := rp2040
        MCU_FAMILY :=  rp2040
        MCU_CDEFS += PICO_RP2040

        MCU_ARCH := cortex-m0plus -mfloat-abi=soft
        MCU_LDPATH := thumb/v6-m/nofp
        MCU_LINKER_SCRIPT := memmap_default.ld
        BOOT_LINKER_SCRIPT := boot_stage2.ld

        MCU_LDSCRIPT_PATH += $(SRC_PATH)/third_party/pico-sdk/src/rp2040/pico_platform/script_include
        MCU_LDSCRIPT_PATH += $(SRC_PATH)/$(PRODUCT)/config/rp2040
        MCU_LDSCRIPT_PATH += $(SRC_PATH)/$(PRODUCT)/config/rp2040/$(BOARD)

    else ifeq ($(filter $(MCU),$(RP2350_LIST)),$(MCU))
        MCU_VARIANT := rp2350
        MCU_FAMILY :=  rp2350
        MCU_CDEFS += PICO_RP2350

        MCU_ARCH := cortex-m33 -mfloat-abi=hard
        MCU_LDPATH := thumb/v8-m.main+fp/hard
        MCU_LINKER_SCRIPT := memmap_default.ld
        BOOT_LINKER_SCRIPT := boot_stage2.ld

        MCU_LDSCRIPT_PATH += $(SRC_PATH)/third_party/pico-sdk/src/rp2350/pico_platform/script_include
        MCU_LDSCRIPT_PATH += $(SRC_PATH)/$(PRODUCT)/config/rp2350
        MCU_LDSCRIPT_PATH += $(SRC_PATH)/$(PRODUCT)/config/rp2350/$(BOARD)

    else
        $(error MCU_VARIANT not set for $(MCU))
    endif

	include $(ADAPTABUILD_PATH)/make/toolchain/arm-none-eabi.mak

    MCU_MAK += third_party/cmsis_core/adaptabuild_module.mak
    MCU_MAK += third_party/pico-sdk/adaptabuild_module.mak

    # ----------------------------------------------------------------------------
    # Avoid adding to the MCU_INCPATH here - if you need to access rp2xxxx headers
    # then consider including $(pico-sdk_INCPATH) in your $(MODULE)_INCPATH)
    # ----------------------------------------------------------------------------

    baz::
	  $(call log_warning,blinky baz)
	  picotool uf2 convert $(BUILD_PATH)/$($(MODULE)_PATH)/$(PRODUCT).elf $(BUILD_PATH)/$($(MODULE)_PATH)/$(PRODUCT).uf2

endif
