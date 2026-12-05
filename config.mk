PRODUCT_SOONG_NAMESPACES += \
    vendor/miuicamera

LOCAL_PATH := vendor/miuicamera

PRODUCT_COPY_FILES += \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/system/etc,$(TARGET_COPY_OUT_SYSTEM)/etc) \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/system/priv-app/ANXCamera/lib/arm,$(TARGET_COPY_OUT_SYSTEM)/priv-app/ANXCamera/lib/arm) \
    $(call find-copy-subdir-files,*,$(LOCAL_PATH)/system/priv-app/ANXCamera/lib/arm64,$(TARGET_COPY_OUT_SYSTEM)/priv-app/ANXCamera/lib/arm64)

PRODUCT_PACKAGES += \
    ANXCamera

# Build
PRODUCT_BROKEN_VERIFY_USES_LIBRARIES := true

# Props
PRODUCT_SYSTEM_PROPERTIES += \
    persist.camera.eis.enabled=1 \
    ro.camera.sound.forced=0 \
    vendor.camera.aux.packagelist=com.android.camera,app.grapheneos.camera \
    vendor.camera.aux.packageblacklist=org.telegram.messenger,com.discord \
    persist.vendor.camera.privapp.list=com.android.camera,app.grapheneos.camera

# Sepolicy
SYSTEM_EXT_PRIVATE_SEPOLICY_DIRS += \
    vendor/miuicamera/sepolicy/private
