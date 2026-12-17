#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit_only.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base.mk)

# Inherit some common PixelOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_tablet_wifionly.mk)
TARGET_SCREEN_WIDTH := 3200
TARGET_SCREEN_HEIGHT := 2136

# Inherit from device makefile.
$(call inherit-product, device/xiaomi/muyu/device.mk)

PRODUCT_DEVICE := muyu
PRODUCT_BRAND := Xiaomi
PRODUCT_NAME := lineage_muyu
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := 24091RPADG

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="missi-user 17 UKQ1.240624.001 OS4.0.4.0.XOYCNXM release-keys" \
    BuildFingerprint=Xiaomi/muyu_global/muyu:17/UKQ1.240624.001/OS4.0.4.0.XOYCNXM:user/release-keys

PRODUCT_SYSTEM_NAME := muyu_global
PRODUCT_SYSTEM_DEVICE := muyu

PRODUCT_BUILD_PROP_OVERRIDES += \
    DeviceName=$(PRODUCT_SYSTEM_DEVICE) \
    DeviceProduct=$(PRODUCT_SYSTEM_NAME)

# Device build-time resource overlays (must come after vendor/lineage overlays)
PRODUCT_PACKAGE_OVERLAYS += device/xiaomi/muyu/overlay

# Match the frame-rate policy used by the Lineage v24 vendor build
PRODUCT_PRODUCT_PROPERTIES += ro.surface_flinger.game_default_frame_rate_override=144

# Use the official 4.0.4 vendor_boot image. Without this, the kernel image
# build regenerates vendor_boot and the OTA contains our incompatible boot chain.
PRODUCT_BUILD_VENDOR_BOOT_IMAGE := false
