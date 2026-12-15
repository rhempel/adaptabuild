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

    # Pick the right MCU_VARIANT

    ifeq ($(filter $(MCU),$(RP2040_LIST)),$(MCU))
        MCU_VARIANT := rp2040
        MCU_FAMILY :=  rp2040
        MCU_CDEFS += PICO_RP2040

        MCU_ARCH := cortex-m0plus -mfloat-abi=soft
        MCU_LDPATH := thumb/v6-m/nofp
        MCU_LINKER_SCRIPT := memmap_default.ld
        BOOT_LINKER_SCRIPT := boot_stage2.ld

    else ifeq ($(filter $(MCU),$(RP2350_LIST)),$(MCU))
        MCU_VARIANT := rp2350
        MCU_FAMILY :=  rp2350
        MCU_CDEFS += PICO_RP2350

        MCU_ARCH := cortex-m33 -mfloat-abi=hard
        MCU_LDPATH := thumb/v8-m.main+fp/hard
        MCU_LINKER_SCRIPT := memmap_default.ld
        BOOT_LINKER_SCRIPT := boot_stage2.ld

    else
        $(error MCU_VARIANT not set for $(MCU))
    endif

	include $(ADAPTABUILD_PATH)/make/toolchain/arm-none-eabi.mak

    MCU_MAK += third_party/cmsis_core/adaptabuild_module.mak
    MCU_MAK += third_party/pico-sdk/adaptabuild_module.mak

# ----------------------------------------------------------------------------
# Avoid adding the MCU_INCPATH here - if you need to access rp2xxxx headers
# then consider including $(pico-sdk_INCPATH)
# ----------------------------------------------------------------------------

 #
 #        MCU_INCPATH += third_party/pico-sdk/src/rp2040/boot_stage2/asminclude
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/boot_stage2/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/hardware_regs/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/hardware_structs/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/pico_platform/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/pico_platform/script_include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2_common/cmsis/stub/CMSIS/Device/RP2040/Include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_fix/rp2040_usb_device_enumeration/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/boot_stage2/asminclude
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/boot_stage2/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/hardware_regs/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/hardware_structs/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/pico_platform/include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2040/pico_platform/script_include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2_common/cmsis/stub/CMSIS/Device/RP2040/Include
#        MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_fix/rp2040_usb_device_enumeration/include

 #   MCU_INCPATH += third_party/pico-sdk/src/boards/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/boot_picobin_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/boot_picoboot_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/boot_uf2_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/hardware_claim/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_base_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_binary_info/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_bit_ops_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_divider_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_stdlib_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_sync/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_time/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_usb_reset_interface_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/common/pico_util/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/boot_bootrom_headers/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/cmsis/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/cmsis/stub/CMSIS/Core/Include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/cmsis/stub/CMSIS/Device
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_adc/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_base/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_boot_lock/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_clocks/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_dcp/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_divider/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_dma/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_exception/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_flash/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_gpio/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_hazard3/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_i2c/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_interp/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_irq/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_pio/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_pll/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_powman/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_psram/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_pwm/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_rcp/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_resets/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_riscv/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_riscv_platform_timer/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_rosc/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_rtc/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_sha256/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_spi/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_sync/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_sync_spin_lock/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_ticks/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_timer/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_uart/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_vreg/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_watchdog/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_xip_cache/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/hardware_xosc/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_aon_timer/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_async_context/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_atomic/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_bootrom/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_btstack/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_clib_interface/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_cxx_options/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_cyw43_arch/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_cyw43_driver/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_double/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_flash/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_float/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_i2c_slave/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_int64_ops/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_low_power/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_lwip/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_malloc/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_mbedtls/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_mem_ops/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_multicore/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_platform_common/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_platform_compiler/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_platform_panic/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_platform_sections/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_printf/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_rand/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_runtime/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_runtime_init/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_sha256/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_standard_link/script_include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_status_led/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_stdio/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_stdio_rtt/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_stdio_semihosting/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_stdio_uart/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_stdio_usb/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_thread_local/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_time_adapter/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_unique_id/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/pico_usb_reset/include
 #   MCU_INCPATH += third_party/pico-sdk/src/rp2_common/tinyusb/include

    baz::
	  $(call log_warning,blinky baz)
	  picotool uf2 convert $(BUILD_PATH)/$($(MODULE)_PATH)/$(PRODUCT).elf $(BUILD_PATH)/$($(MODULE)_PATH)/$(PRODUCT).uf2

endif
