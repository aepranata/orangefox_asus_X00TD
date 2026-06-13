#
# Copyright (c) 2022 Team Win Recovery Project
#
# SPDX-License-Identifier: Apache-2.0
#

# ------------------------------------------------------------------
# Inherited Product Makefiles
# Base AOSP product configuration (64-bit only target)
# ------------------------------------------------------------------
$(call inherit-product, $(SRC_TARGET_DIR)/product/aosp_base.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)

# ------------------------------------------------------------------
# Packages
# Qualcomm common decryption binaries (FBE support)
# ------------------------------------------------------------------
PRODUCT_PACKAGES += \
    qcom_decrypt \
    qcom_decrypt_fbe

# ------------------------------------------------------------------
# Partitions
# Enable dynamic partitions and retrofit support for upgrading
# devices originally shipped with static partitions
# ------------------------------------------------------------------
PRODUCT_USE_DYNAMIC_PARTITIONS := true
PRODUCT_RETROFIT_DYNAMIC_PARTITIONS := true

# ------------------------------------------------------------------
# Security
# Platform version and security patch level information
# ------------------------------------------------------------------
PLATFORM_VERSION := 16.1.0
PLATFORM_SECURITY_PATCH := 2099-12-31
VENDOR_SECURITY_PATCH := $(PLATFORM_SECURITY_PATCH)
PLATFORM_VERSION_LAST_STABLE := $(PLATFORM_VERSION)

# ------------------------------------------------------------------
# Soong Namespaces
# Register this device tree as a Soong namespace
# ------------------------------------------------------------------
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)
