#
# TWRP product for ADVAN 1013 (ADVAN_TAB_VX_LITE / Alldocube iPlay 50 rebrand)
# Build with manifest: minimal-manifest-twrp/platform_manifest_twrp_aosp -b twrp-12.1
#

# Inherit from those products. Most specific first.
$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)

# Common TWRP config (provided by vendor/twrp in twrp-12.1 manifest)
$(call inherit-product, vendor/twrp/config/common.mk)

# Inherit from ADVAN_TAB_VX_LITE device
$(call inherit-product, device/advan/ADVAN_TAB_VX_LITE/device.mk)

PRODUCT_DEVICE := ADVAN_TAB_VX_LITE
PRODUCT_NAME := twrp_ADVAN_TAB_VX_LITE
PRODUCT_BRAND := ADVAN
PRODUCT_MODEL := 1013
PRODUCT_MANUFACTURER := advan

PRODUCT_GMS_CLIENTID_BASE := android-advandigital

PRODUCT_BUILD_PROP_OVERRIDES += \
    PRIVATE_BUILD_DESC="ums512_1h10_Natv-user 13 TP1A.220624.014 82490 release-keys"

BUILD_FINGERPRINT := ADVAN/TAB_VX_LITE/ADVAN_TAB_VX_LITE:13/TP1A.220624.014/82490:user/release-keys
