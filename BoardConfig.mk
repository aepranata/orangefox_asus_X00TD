#
# Copyright (c) 2022 Team Win Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# ------------------------------------------------------------------
# Device Path
# ------------------------------------------------------------------
DEVICE_PATH := device/asus/X00TD

# ------------------------------------------------------------------
# General build configuration
# ------------------------------------------------------------------
ALLOW_MISSING_DEPENDENCIES := true

# ------------------------------------------------------------------
# Architecture
# Primary (64-bit) and secondary (32-bit) CPU architecture settings
# ------------------------------------------------------------------
TARGET_ARCH := arm64
TARGET_ARCH_VARIANT := armv8-a
TARGET_CPU_ABI := arm64-v8a
TARGET_CPU_ABI2 :=
TARGET_CPU_VARIANT := generic

TARGET_2ND_ARCH := arm
TARGET_2ND_ARCH_VARIANT := armv7-a-neon
TARGET_2ND_CPU_ABI := armeabi-v7a
TARGET_2ND_CPU_ABI2 := armeabi
TARGET_2ND_CPU_VARIANT := generic

# Build a 64-bit recovery image and use 64-bit binder
TARGET_BOARD_SUFFIX := _64
TARGET_USES_64_BIT_BINDER := true

# ------------------------------------------------------------------
# Assert
# Device identifier check used during OTA/zip flashing
# ------------------------------------------------------------------
TARGET_OTA_ASSERT_DEVICE := ASUS_X00TD,X00TD,X00T

# ------------------------------------------------------------------
# Bootloader
# ------------------------------------------------------------------
TARGET_BOOTLOADER_BOARD_NAME := sdm636
TARGET_NO_BOOTLOADER := true

# ------------------------------------------------------------------
# Crypto
# Enable support for decrypting File-Based Encryption (FBE) on
# Qualcomm devices
# ------------------------------------------------------------------
TW_INCLUDE_CRYPTO := true
TW_INCLUDE_CRYPTO_FBE := true
BOARD_USES_QCOM_FBE_DECRYPTION := true

# ------------------------------------------------------------------
# Kernel
# Boot image generation: kernel cmdline, header, prebuilt kernel
# ------------------------------------------------------------------
BOARD_KERNEL_CMDLINE := androidboot.configfs=true
BOARD_KERNEL_CMDLINE += androidboot.console=ttyMSM0
BOARD_KERNEL_CMDLINE += androidboot.hardware=qcom
BOARD_KERNEL_CMDLINE += androidboot.selinux=permissive
BOARD_KERNEL_CMDLINE += androidboot.usbcontroller=a800000.dwc3
BOARD_KERNEL_CMDLINE += console=ttyMSM0,115200,n8
BOARD_KERNEL_CMDLINE += earlycon=msm_hsl_uart,0xc170000
BOARD_KERNEL_CMDLINE += ehci-hcd.park=3
BOARD_KERNEL_CMDLINE += lpm_levels.sleep_disabled=1
BOARD_KERNEL_CMDLINE += msm_rtb.filter=0x37
BOARD_KERNEL_CMDLINE += sched_enable_hmp=1
BOARD_KERNEL_CMDLINE += sched_enable_power_aware=1
BOARD_KERNEL_CMDLINE += service_locator.enable=1
BOARD_KERNEL_CMDLINE += user_debug=31

# Extra cmdline args required when dynamic partitions are enabled
ifeq ($(PRODUCT_USE_DYNAMIC_PARTITIONS),true)
BOARD_KERNEL_CMDLINE += androidboot.android_dt_dir=/non-existent
BOARD_KERNEL_CMDLINE += androidboot.boot_devices=soc/c0c4000.sdhci
endif

# Boot image header / layout settings
BOARD_KERNEL_BASE := 0x00000000
BOARD_BOOT_HEADER_VERSION := 1
BOARD_KERNEL_PAGESIZE := 4096
BOARD_RAMDISK_OFFSET := 0x01000000
BOARD_KERNEL_TAGS_OFFSET := 0x00000100
BOARD_MKBOOTIMG_ARGS += --ramdisk_offset $(BOARD_RAMDISK_OFFSET)
BOARD_MKBOOTIMG_ARGS += --tags_offset $(BOARD_KERNEL_TAGS_OFFSET)
BOARD_MKBOOTIMG_ARGS += --header_version $(BOARD_BOOT_HEADER_VERSION)

# Path to prebuilt kernel image
TARGET_PREBUILT_KERNEL := device/atiga/kernel-prebuilts/X00TD/Image.gz-dtb

# ------------------------------------------------------------------
# Partitions
# Dynamic partition / super partition layout and filesystem support
# ------------------------------------------------------------------
BOARD_USES_METADATA_PARTITION := true
BOARD_FLASH_BLOCK_SIZE := 262144 # (BOARD_KERNEL_PAGESIZE * 64)
BOARD_RECOVERYIMAGE_PARTITION_SIZE := 67108864

BOARD_SUPER_PARTITION_BLOCK_DEVICES := vendor system
BOARD_SUPER_PARTITION_METADATA_DEVICE := system
BOARD_SUPER_PARTITION_VENDOR_DEVICE_SIZE := 838860800 # 800 MiB
BOARD_SUPER_PARTITION_SYSTEM_DEVICE_SIZE := 4294967296 # 4 GiB
BOARD_SUPER_PARTITION_SIZE := $(shell expr $(BOARD_SUPER_PARTITION_SYSTEM_DEVICE_SIZE) + $(BOARD_SUPER_PARTITION_VENDOR_DEVICE_SIZE))

BOARD_SUPER_PARTITION_GROUPS := X00TD_dynpart
BOARD_X00TD_DYNPART_SIZE := $(shell expr $(BOARD_SUPER_PARTITION_SIZE) - 4194304)
BOARD_X00TD_DYNPART_PARTITION_LIST := $(ALL_PARTITIONS)

# Filesystem support for user data images
TARGET_USERIMAGES_USE_EXT4 := true
TARGET_USERIMAGES_USE_F2FS := true

# Output path for the vendor partition
TARGET_COPY_OUT_VENDOR := vendor

# ------------------------------------------------------------------
# Platform
# SoC and GPU identifiers
# ------------------------------------------------------------------
TARGET_BOARD_PLATFORM := sdm660
TARGET_BOARD_PLATFORM_GPU := qcom-adreno509
QCOM_BOARD_PLATFORMS += $(TARGET_BOARD_PLATFORM)

# ------------------------------------------------------------------
# Recovery
# Display pixel format used by the recovery graphics
# ------------------------------------------------------------------
TARGET_RECOVERY_PIXEL_FORMAT := "RGBX_8888"

# ------------------------------------------------------------------
# SEPolicy
# Additional vendor SELinux policy directories
# ------------------------------------------------------------------
BOARD_VENDOR_SEPOLICY_DIRS += $(DEVICE_PATH)/sepolicy/vendor

# ------------------------------------------------------------------
# TWRP Configuration
# General TWRP UI, filesystem, and feature toggles
# ------------------------------------------------------------------
TW_THEME := portrait_hdpi
RECOVERY_SDCARD_ON_DATA := true
TARGET_RECOVERY_QCOM_RTC_FIX := true
TW_BRIGHTNESS_PATH := "/sys/class/leds/lcd-backlight/brightness"
TW_MAX_BRIGHTNESS := 255
TW_INCLUDE_NTFS_3G := true
TW_EXTRA_LANGUAGES := true
TW_SCREEN_BLANK_ON_BOOT := true
TW_INPUT_BLACKLIST := "hbtp_vm"
TW_USE_TOOLBOX := true
TW_EXCLUDE_TWRPAPP := true

TW_ENABLE_BLKDISCARD := true
TW_EXCLUDE_APEX := true
TW_EXCLUDE_PYTHON := true
TW_INCLUDE_RESETPROP := true

TW_DEVICE_VERSION := A³-X00TD-12.1_r1

# ------------------------------------------------------------------
# TWRP Debug Flags
# Enable logcat capture within recovery
# ------------------------------------------------------------------
TWRP_INCLUDE_LOGCAT := true
TARGET_USES_LOGD := true

# ------------------------------------------------------------------
# PBRP Torch
# Flashlight sysfs path used by PitchBlack Recovery torch feature
# ------------------------------------------------------------------
PB_TORCH_PATH := "/sys/class/leds/led:torch_0"
