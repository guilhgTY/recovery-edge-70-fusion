#
# Copyright (C) 2026 The Android Open Source Project
# Copyright (C) 2026 SebaUbuntu's TWRP device tree generator
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Inherit some common Omni stuff.
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from marvel device
$(call inherit-product, device/motorola/marvel/device.mk)

PRODUCT_DEVICE := marvel
PRODUCT_NAME := twrp_marvel
PRODUCT_BRAND := motorola
PRODUCT_MODEL := marvel
PRODUCT_MANUFACTURER := motorola

PRODUCT_GMS_CLIENTID_BASE := android-motorola

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="marvel-user 14 UWE34HSV-A171-ST4 4f3d2 release-keys"

BUILD_FINGERPRINT := motorola/marvel/marvel:14/UWE34HSV-A171-ST4/4f3d2:user/release-keys
