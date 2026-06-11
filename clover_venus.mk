#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from venus device
$(call inherit-product, device/xiaomi/venus/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/clover/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := venus
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := M2011K2G
PRODUCT_NAME := clover_venus

# Clover
CLOVER_MAINTAINER := Akitlove
TARGET_ENABLE_BLUR := true
WITH_GMS := true
TARGET_BOOT_ANIMATION_RES := 1440
TARGET_INCLUDE_PIXEL_LAUNCHER := false
TARGET_SUPPORTS_QUICK_TAP := true
TARGET_FACE_UNLOCK_SUPPORTED := true

# Signing Keys
-include vendor/lineage-priv/keys/keys.mk

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="venus_global-user 14 UKQ1.240624.001 OS2.0.3.0.UKBMIXM release-keys" \
    BuildFingerprint=Xiaomi/venus_global/venus:14/UKQ1.240624.001/OS2.0.3.0.UKBMIXM:user/release-keys \
    DeviceProduct=venus \
    SystemName=venus_global
