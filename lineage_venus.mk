#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

# Inherit from venus device
$(call inherit-product, device/xiaomi/venus/device.mk)

# Inherit some common LineageOS stuff.
$(call inherit-product, vendor/lineage/config/common_full_phone.mk)

# Device identifier. This must come after all inclusions
PRODUCT_BRAND := Xiaomi
PRODUCT_DEVICE := venus
PRODUCT_MANUFACTURER := Xiaomi
PRODUCT_MODEL := M2011K2G
PRODUCT_NAME := lineage_venus

TARGET_DISABLE_EPPE := true
#Enable blur effects
TARGET_ENABLE_BLUR := true

# Camera information (multiple sensors supported)
AXION_CAMERA_REAR_INFO := 108,13,5
AXION_CAMERA_FRONT_INFO := 20

# Maintainer name (underscores become spaces in the UI)
AXION_MAINTAINER := Akitlove

# Processor name (underscores become spaces)
AXION_PROCESSOR := Snapdragon_888_(5_nm)
PERF_GOV_SUPPORTED := true
PERF_DEFAULT_GOV := schedutil
PERF_ANIM_OVERRIDE := true

# GPU
GPU_FREQS_PATH := /sys/class/kgsl/kgsl-3d0/devfreq/available_frequencies
GPU_MIN_FREQ_PATH := /sys/class/kgsl/kgsl-3d0/devfreq/min_freq

# Charging
BYPASS_CHARGE_SUPPORTED := true

# Prebuilt LineageOS Apps
TARGET_INCLUDES_LOS_PREBUILTS := true

# refresh rate list (optional) - defining this flags makes the controller skip the parsing of Display.Mode refresh rates
# for supported refresh rates. The refresh rate controller will also assume that all the defined refresh rates are "supported"
TARGET_SUPPORTED_REFRESH_RATES := 60,120
TARGET_TOUCH_BOOST_SUPPORTED := true

PRODUCT_GMS_CLIENTID_BASE := android-xiaomi

PRODUCT_BUILD_PROP_OVERRIDES += \
    BuildDesc="venus_global-user 14 UKQ1.240624.001 OS2.0.2.0.UKBMIXM release-keys" \
    BuildFingerprint=Xiaomi/venus_global/venus:14/UKQ1.240624.001/OS2.0.2.0.UKBMIXM:user/release-keys \
    DeviceProduct=venus \
    SystemName=venus_global
