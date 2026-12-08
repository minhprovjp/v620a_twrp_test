$(call inherit-product, $(SRC_TARGET_DIR)/product/core_64_bit.mk)
$(call inherit-product, $(SRC_TARGET_DIR)/product/full_base_telephony.mk)
$(call inherit-product, device/vsmart/V620A/device.mk)

PRODUCT_DEVICE := V620A
PRODUCT_NAME := omni_V620A
PRODUCT_BRAND := vsmart
PRODUCT_MODEL := Live
PRODUCT_MANUFACTURER := vsmart
PRODUCT_GMS_CLIENTID_BASE := android-vsmart
