#
# Copyright (C) 2025 The LineageOS Project
#
# SPDX-License-Identifier: Apache-2.0
#

DEVICE_PATH := device/xiaomi/muyu
KERNEL_PATH := $(DEVICE_PATH)-kernel

# Inherit from the common OEM chipset makefile.
$(call inherit-product, device/xiaomi/sm8635-common/common.mk)

# The official vendor is Android 14 (API 34); include the VNDK v34 compatibility
# APEX in system_ext so linkerconfig can build the vendor linker namespaces.
PRODUCT_EXTRA_VNDK_VERSIONS := 34

# Fingerprint
$(call soong_config_set,XIAOMI_BIOMETRICS_FINGERPRINT,USE_NEW_IMPL,true)
$(call soong_config_set,XIAOMI_BIOMETRICS_FINGERPRINT,IMPL_VER,V2)

PRODUCT_PACKAGES += \
    android.hardware.biometrics.fingerprint-service.xiaomi

PRODUCT_COPY_FILES += \
    frameworks/native/data/etc/android.hardware.fingerprint.xml:$(TARGET_COPY_OUT_VENDOR)/etc/permissions/android.hardware.fingerprint.xml

# Keyboard
PRODUCT_PACKAGES += \
    Vendor_15d9_Product_00a3.idc \
    xiaomi-keyboard

# Overlays
PRODUCT_PACKAGES += \
    FrameworksResMuyu \
    SettingsProviderResMuyu

# Rootdir
PRODUCT_PACKAGES += \
    init.muyu.rc

# Soong namespaces
PRODUCT_SOONG_NAMESPACES += \
    $(LOCAL_PATH)

# Inherit the proprietary files
$(call inherit-product, vendor/xiaomi/muyu/muyu-vendor.mk)

# Vendor soong namespaces (generated vendor.mk does not carry PRODUCT_SOONG_NAMESPACES)
PRODUCT_SOONG_NAMESPACES += \
    vendor/xiaomi/sm8635-common \
    vendor/xiaomi/muyu

# Modules lost when the prebuilt composer service was replaced by copy rules
PRODUCT_PACKAGES += \
    vendor.qti.hardware.display.composer-service.rc \
    CneApp.libvndfwk_detect_jni.qti_vendor_symlink

# === Restored product modules from device.mk.bak-before-clean (599-line config) ===
# Display composer dependency libraries (soong modules need PRODUCT_PACKAGES)
PRODUCT_PACKAGES += \
    libdfintf \
    libtinyxml2_1 \
    libclient2slpi.notifier \
    vendor.xiaomi.hardware.displayfeature_aidl-V2-ndk \
    vendor.xiaomi.hardware.display.mihwcextension-V1-ndk \
    vendor.xiaomi.sensor.citsensorservice-V1-ndk

# Vendor soong namespace (Android.bp modules under vendor/xiaomi/sm8635-common)
PRODUCT_SOONG_NAMESPACES += \
    vendor/xiaomi/sm8635-common \
    vendor/xiaomi/muyu

# Extra soong modules (vendor blobs)
PRODUCT_PACKAGES += \
    android.automotive.watchdog-V2-ndk.vendor \
    android.frameworks.sensorservice-V1-ndk.vendor \
    android.frameworks.sensorservice@1.0.vendor \
    android.hardware.audio.common-V1-ndk.vendor \
    android.hardware.audio.common@2.0-util.vendor \
    android.hardware.audio.common@4.0-util.vendor \
    android.hardware.audio.common@4.0.vendor \
    android.hardware.audio.common@5.0-util.vendor \
    android.hardware.audio.common@6.0-util.vendor \
    android.hardware.audio.common@6.0.vendor \
    android.hardware.audio.effect@2.0-impl \
    android.hardware.audio.effect@2.0-util.vendor \
    android.hardware.audio.effect@2.0.vendor \
    android.hardware.audio.effect@4.0-impl \
    android.hardware.audio.effect@4.0-util.vendor \
    android.hardware.audio.effect@4.0.vendor \
    android.hardware.audio.effect@5.0-impl \
    android.hardware.audio.effect@5.0-util.vendor \
    android.hardware.audio.effect@5.0.vendor \
    android.hardware.audio.effect@6.0-impl \
    android.hardware.audio.effect@6.0-util.vendor \
    android.hardware.audio.effect@6.0.vendor \
    android.hardware.audio@2.0-impl \
    android.hardware.audio@2.0-util.vendor \
    android.hardware.audio@2.0.vendor \
    android.hardware.audio@4.0-impl \
    android.hardware.audio@4.0-util.vendor \
    android.hardware.audio@4.0.vendor \
    android.hardware.audio@5.0-impl \
    android.hardware.audio@5.0-util.vendor \
    android.hardware.audio@5.0.vendor \
    android.hardware.audio@6.0-impl \
    android.hardware.audio@6.0-util.vendor \
    android.hardware.audio@6.0.vendor \
    android.hardware.audio@7.0-impl \
    android.hardware.audio@7.0-util.vendor \
    android.hardware.authsecret-V1-ndk.vendor \
    android.hardware.authsecret@1.0.vendor \
    android.hardware.automotive.vehicle@2.0-manager-lib \
    android.hardware.automotive.vehicle@2.0.vendor \
    android.hardware.biometrics.common-V2-ndk.vendor \
    android.hardware.biometrics.common-V3-ndk.vendor \
    android.hardware.biometrics.face-V2-ndk.vendor \
    android.hardware.biometrics.face-V3-ndk.vendor \
    android.hardware.biometrics.fingerprint-V3-ndk.vendor \
    android.hardware.bluetooth.audio-V3-ndk.vendor \
    android.hardware.bluetooth.audio@2.0-impl \
    android.hardware.bluetooth@1.0.vendor \
    android.hardware.bluetooth@1.1.vendor \
    android.hardware.camera.device-V2-ndk.vendor \
    android.hardware.camera.provider-V1-external-impl \
    android.hardware.camera.provider-V1-external-service \
    android.hardware.camera.provider-V1-ndk.vendor \
    android.hardware.camera.provider-V2-ndk.vendor \
    android.hardware.cas-V1-ndk.vendor \
    android.hardware.contexthub-V2-ndk.vendor \
    android.hardware.drm-V1-ndk.vendor \
    android.hardware.dumpstate-V1-ndk.vendor \
    android.hardware.gatekeeper-V1-ndk.vendor \
    android.hardware.gatekeeper@1.0.vendor \
    android.hardware.gnss-V3-ndk.vendor \
    android.hardware.graphics.composer@2.1.vendor \
    android.hardware.graphics.composer@2.2.vendor \
    android.hardware.graphics.composer@2.3.vendor \
    android.hardware.health-V2-ndk.vendor \
    android.hardware.health@1.0.vendor \
    android.hardware.health@2.0.vendor \
    android.hardware.health@2.1.vendor \
    android.hardware.identity-V5-ndk.vendor \
    android.hardware.keymaster-V3-ndk.vendor \
    android.hardware.keymaster@3.0.vendor \
    android.hardware.keymaster@4.0.vendor \
    android.hardware.keymaster@4.1.vendor \
    android.hardware.media.bufferpool2-V1-ndk.vendor \
    android.hardware.media.c2@1.0.vendor \
    android.hardware.media.c2@1.1.vendor \
    android.hardware.media.c2@1.2.vendor \
    android.hardware.nfc-V1-ndk.vendor \
    android.hardware.nfc@1.0.vendor \
    android.hardware.nfc@1.1.vendor \
    android.hardware.nfc@1.2.vendor \
    android.hardware.power-V4-ndk.vendor \
    android.hardware.radio-V2-ndk.vendor \
    android.hardware.radio.config-V2-ndk.vendor \
    android.hardware.radio.data-V2-ndk.vendor \
    android.hardware.radio.messaging-V2-ndk.vendor \
    android.hardware.radio.modem-V2-ndk.vendor \
    android.hardware.radio.network-V2-ndk.vendor \
    android.hardware.radio.sap-V1-ndk.vendor \
    android.hardware.radio.sim-V2-ndk.vendor \
    android.hardware.radio.voice-V2-ndk.vendor \
    android.hardware.radio@1.2.vendor \
    android.hardware.radio@1.3.vendor \
    android.hardware.radio@1.4.vendor \
    android.hardware.radio@1.5.vendor \
    android.hardware.radio@1.6.vendor \
    android.hardware.secure_element-V1-ndk.vendor \
    android.hardware.secure_element@1.0.vendor \
    android.hardware.secure_element@1.1.vendor \
    android.hardware.secure_element@1.2.vendor \
    android.hardware.security.keymint-V2-ndk.vendor \
    android.hardware.security.keymint-V3-ndk.vendor \
    android.hardware.security.rkp-V3-ndk.vendor \
    android.hardware.security.sharedsecret-V1-ndk.vendor \
    android.hardware.sensors-V2-ndk.vendor \
    android.hardware.sensors-service.multihal \
    android.hardware.soundtrigger@2.2-impl \
    android.hardware.thermal-V1-ndk.vendor \
    android.hardware.thermal@1.0.vendor \
    android.hardware.thermal@2.0.vendor \
    android.hardware.usb-V1-ndk.vendor \
    android.hardware.weaver-V2-ndk.vendor \
    android.hardware.wifi-V1-ndk.vendor \
    android.hardware.wifi.hostapd-V1-ndk.vendor \
    android.hardware.wifi.supplicant-V1-ndk.vendor \
    android.hardware.wifi.supplicant-V2-ndk.vendor \
    android.media.audio.common.types-V2-ndk.vendor \
    android.se.omapi-V1-ndk.vendor \
    android.system.net.netd-V1-ndk.vendor \
    android.system.wifi.keystore@1.0.vendor \
    androidx.camera.extensions.impl \
    audio.usb.default \
    camera.device-external-impl \
    color_sampling_test \
    color_sampling_tool \
    com.dsi.ant@1.0.vendor \
    cplay \
    framework-permission-aidl-cpp.vendor \
    hostapd_cli \
    iw_vendor \
    lib_android_keymaster_keymint_utils.vendor \
    libalsautils.vendor \
    libandroid_runtime_lazy.vendor \
    libavservices_minijail.vendor \
    libcamera2ndk_vendor \
    libcodec2_hidl@1.0.vendor \
    libcodec2_hidl@1.1.vendor \
    libcodec2_hidl@1.2.vendor \
    libcodec2_hidl_plugin \
    libcodec2_soft_common.vendor \
    libcodec2_vndk.vendor \
    libcppbor_external.vendor \
    libcppcose_rkp.vendor \
    libdrm.vendor \
    libdrmutils \
    libext2_uuid.vendor \
    libhidltransport.vendor \
    libhwbinder.vendor \
    libimage_io.vendor \
    libjpegdecoder.vendor \
    libjpegencoder.vendor \
    libjson \
    libkeymaster_messages.vendor \
    libkeymaster_portable.vendor \
    libkeystore-wifi-hidl \
    libpalclient \
    libpcap.vendor \
    libprotobuf-cpp-full-21.7.vendor \
    libprotobuf-cpp-lite-21.7.vendor \
    libpsi.vendor \
    libqdMetaData \
    libqti_vndfwk_detect.vendor \
    librmnetctl \
    libruy.vendor \
    libsensorndkbridge \
    libsfplugin_ccodec_utils.vendor \
    libsgutils2 \
    libsoft_attestation_cert.vendor \
    libsparse.vendor \
    libstagefright_aidl_bufferpool2.vendor \
    libstagefright_bufferpool@2.0.1.vendor \
    libtensorflowlite_c.vendor \
    libtextclassifier_hash.vendor \
    libtflite.vendor \
    libultrahdr.vendor \
    libvndfwk_detect_jni.qti.vendor \
    libvndfwk_detect_jni.qti_vendor \
    libwfdaac_vendor \
    libwpa_client \
    nqnfcinfo \
    qspa_vendor.rc \
    sg_write_buffer \
    system_core_charger_res_images_battery_fail.png_default_vendor \
    system_core_charger_res_images_battery_scale.png_default_vendor \
    tcpdump_vendor \
    vendor.display.config@1.0.vendor \
    vendor.display.config@1.1.vendor \
    vendor.display.config@1.10.vendor \
    vendor.display.config@1.11.vendor \
    vendor.display.config@1.2.vendor \
    vendor.display.config@1.3.vendor \
    vendor.display.config@1.4.vendor \
    vendor.display.config@1.5.vendor \
    vendor.display.config@1.6.vendor \
    vendor.display.config@1.7.vendor \
    vendor.display.config@1.8.vendor \
    vendor.display.config@1.9.vendor \
    vendor.nxp.nxpese@1.0.vendor \
    vendor.nxp.nxpnfc_aidl-V1-ndk.vendor \
    vendor.qti.hardware.bluetooth.audio-V1-ndk.vendor \
    vendor.qti.hardware.bluetooth_audio@2.0.vendor \
    vendor.qti.hardware.bluetooth_audio@2.1.vendor \
    vendor.qti.hardware.btconfigstore@1.0.vendor \
    vendor.qti.hardware.btconfigstore@2.0.vendor \
    vendor.qti.hardware.camera.aon-V1-ndk.vendor \
    vendor.qti.hardware.camera.offlinecamera-V1-ndk.vendor \
    vendor.qti.hardware.camera.offlinecamera-V2-ndk.vendor \
    vendor.qti.hardware.camera.postproc@1.0.vendor \
    vendor.qti.hardware.capabilityconfigstore@1.0.vendor \
    vendor.qti.hardware.display.allocator@1.0.vendor \
    vendor.qti.hardware.display.allocator@3.0.vendor \
    vendor.qti.hardware.display.allocator@4.0.vendor \
    vendor.qti.hardware.display.color-V1-ndk.vendor \
    vendor.qti.hardware.display.composer@1.0.vendor \
    vendor.qti.hardware.display.composer@2.0.vendor \
    vendor.qti.hardware.display.config-V1-ndk.vendor \
    vendor.qti.hardware.display.config-V10-ndk.vendor \
    vendor.qti.hardware.display.config-V11-ndk.vendor \
    vendor.qti.hardware.display.config-V2-ndk.vendor \
    vendor.qti.hardware.display.config-V3-ndk.vendor \
    vendor.qti.hardware.display.config-V4-ndk.vendor \
    vendor.qti.hardware.display.config-V5-ndk.vendor \
    vendor.qti.hardware.display.config-V6-ndk.vendor \
    vendor.qti.hardware.display.config-V7-ndk.vendor \
    vendor.qti.hardware.display.config-V8-ndk.vendor \
    vendor.qti.hardware.display.config-V9-ndk.vendor \
    vendor.qti.hardware.display.mapper@1.0.vendor \
    vendor.qti.hardware.display.mapper@1.1.vendor \
    vendor.qti.hardware.display.mapper@2.0.vendor \
    vendor.qti.hardware.display.postproc-V1-ndk.vendor \
    vendor.qti.hardware.pal@1.0.vendor \
    vendor.qti.hardware.perf@2.0.vendor \
    vendor.qti.hardware.perf@2.1.vendor \
    vendor.qti.hardware.perf@2.2.vendor \
    vendor.qti.hardware.perf@2.3.vendor \
    vendor.qti.hardware.servicetracker@1.0.vendor \
    vendor.qti.hardware.servicetracker@1.1.vendor \
    vendor.qti.hardware.servicetrackeraidl-V1-ndk.vendor \
    vendor.qti.hardware.systemhelper@1.0.vendor \
    vendor.qti.hardware.wifi.supplicant-V1-ndk.vendor \
    vulkan.pastel \
    wpa_cli

# Extra soong modules (composer rc + CneApp symlink)
PRODUCT_PACKAGES += \
    vendor.qti.hardware.display.composer-service.rc \
    CneApp.libvndfwk_detect_jni.qti_vendor_symlink

# Extra soong modules 2 (vendor completeness)
PRODUCT_PACKAGES += \
    IPACM_Filter_cfg.xml \
    IPACM_cfg.xml \
    android.hardware.audio.common-util.vendor \
    android.hardware.audio.common@5.0.vendor \
    android.hardware.audio.common@7.0-enums.vendor \
    android.hardware.audio.common@7.0-util.vendor \
    android.hardware.audio.common@7.0.vendor \
    android.hardware.audio.common@7.1-enums.vendor \
    android.hardware.audio.common@7.1-util.vendor \
    android.hardware.audio.effect@7.0-impl \
    android.hardware.audio.effect@7.0-util.vendor \
    android.hardware.audio.effect@7.0.vendor \
    android.hardware.audio@7.0.vendor \
    android.hardware.audio@7.1-impl \
    android.hardware.audio@7.1-util.vendor \
    android.hardware.audio@7.1.vendor \
    android.hardware.biometrics.common.thread.vendor \
    android.hardware.biometrics.common.util.vendor \
    android.hardware.bluetooth.audio@2.0.vendor \
    android.hardware.bluetooth.audio@2.1.vendor \
    android.hardware.boot-V1-ndk.vendor \
    android.hardware.boot-service.qti \
    android.hardware.boot@1.0.vendor \
    android.hardware.boot@1.1.vendor \
    android.hardware.camera.common-V1-ndk.vendor \
    android.hardware.camera.device-V1-ndk.vendor \
    android.hardware.camera.metadata-V1-ndk.vendor \
    android.hardware.camera.metadata-V2-ndk.vendor \
    android.hardware.drm-service.clearkey \
    android.hardware.graphics.allocator-V1-ndk.vendor \
    android.hardware.graphics.composer3-V2-ndk.vendor \
    android.hardware.graphics.mapper@4.0-impl-qti-display \
    android.hardware.hardware_keystore.xml \
    android.hardware.health-V1-ndk.vendor \
    android.hardware.health-service.qti \
    android.hardware.ir-V1-ndk.vendor \
    android.hardware.ir-service.example \
    android.hardware.keymaster-V4-ndk.vendor \
    android.hardware.light-V2-ndk.vendor \
    android.hardware.power@1.0.vendor \
    android.hardware.power@1.1.vendor \
    android.hardware.power@1.2.vendor \
    android.hardware.radio@1.0.vendor \
    android.hardware.radio@1.1.vendor \
    android.hardware.renderscript@1.0-impl \
    android.hardware.security.keymint-V1-ndk.vendor \
    android.hardware.security.secureclock-V1-ndk.vendor \
    android.hardware.sensors@1.0.vendor \
    android.hardware.sensors@2.0-ScopedWakelock.vendor \
    android.hardware.sensors@2.0.vendor \
    android.hardware.sensors@2.1.vendor \
    android.hardware.soundtrigger@2.1.vendor \
    android.hardware.soundtrigger@2.2.vendor \
    android.hardware.soundtrigger@2.3-impl \
    android.hardware.soundtrigger@2.3.vendor \
    android.hardware.tetheroffload-V1-ndk.vendor \
    android.hardware.thermal-service.qti \
    android.hardware.usb-service.qti \
    android.hardware.usb.gadget-V1-ndk.vendor \
    android.hardware.usb.gadget-service.qti \
    android.hardware.usb.gadget@1.0.vendor \
    android.hardware.usb.gadget@1.1.vendor \
    android.hardware.wifi-service \
    android.hidl.allocator@1.0.vendor \
    android.system.keystore2-V1-ndk.vendor \
    audio.bluetooth.default \
    audio.primary.default \
    audio.r_submix.default \
    audioadsprpcd \
    awk_vendor \
    boringssl_self_test.zygote64.rc \
    boringssl_self_test.zygote64_32.rc \
    boringssl_self_test_vendor \
    checkpoint_gc \
    vendor_lib_rfsa_adsp_chre_qsh_shim_so \
    dumpsys_vendor \
    firmware_WCNSS_qcom_cfg.kiwi_v2.ini_symlink \
    firmware_WCNSS_qcom_cfg.qca6750.ini_symlink \
    firmware_wlan_mac.kiwi_v2.bin_symlink \
    firmware_wlan_mac.qca6750.bin_symlink \
    firmware_wlanmdsp.otaupdate_symlink \
    fs_config_dirs_vendor \
    fs_config_files_vendor \
    gralloc.default \
    group_vendor \
    hostapd \
    init.qcom.usb.rc \
    init.qcom.usb.sh \
    init.qti.display_boot.rc \
    init.qti.display_boot.sh \
    ipacm \
    vendor_lib_rfsa_adsp_libCalculator_skel_so \
    vendor_lib_rfsa_adsp_libDspIOProxy_skel_so \
    vendor_lib_rfsa_adsp_libQnnHtpV73_so \
    vendor_lib_rfsa_adsp_libQnnHtpV73QemuDriver_so \
    vendor_lib_rfsa_adsp_libQnnHtpV73Skel_so \
    vendor_lib_rfsa_adsp_libQnnHtpV75_so \
    vendor_lib_rfsa_adsp_libQnnHtpV75Skel_so \
    vendor_lib_rfsa_adsp_libQnnSaver_so \
    vendor_lib_rfsa_adsp_libQnnSystem_so \
    vendor_lib_rfsa_adsp_libSnpeHtpV73Skel_so \
    vendor_lib_rfsa_adsp_libSnpeHtpV75Skel_so \
    vendor_lib_rfsa_adsp_libadsp_jpege_skel_so \
    libagm_compress_plugin \
    libagm_mixer_plugin \
    libagm_pcm_plugin \
    libagmclient \
    vendor_lib_rfsa_adsp_libarc_htp_driver_skel_so \
    libaudiochargerlistener \
    libaudiopreprocessing \
    libbatterylistener \
    libbinderdebug.vendor \
    vendor_lib_rfsa_adsp_libbitml_nsp_skel_so \
    libbluetooth_audio_session \
    libbluetooth_audio_session_aidl.vendor \
    libbundlewrapper \
    libcld80211 \
    libclearkeycasplugin \
    libcustomva_intf \
    libdownmix \
    libdrmclearkeyplugin \
    vendor_lib_rfsa_adsp_libdsp_streamer_binning_so \
    vendor_lib_rfsa_adsp_libdsp_streamer_qvrcam_receiver_so \
    libdynproc \
    libeffectproxy \
    libeffects \
    libeffectsconfig.vendor \
    vendor_lib_rfsa_adsp_libeye_tracking_dsp_sample_skel_so \
    libflatbuffers-cpp.vendor \
    libfmpal \
    libgralloccore \
    libgrallocutils \
    vendor_lib_rfsa_adsp_libhalide_hexagon_remote_skel_so \
    libhapticgenerator \
    libhfp_pal \
    libhidparser \
    libhotword_intf \
    libipanat \
    libkeystore-engine-wifi-hidl \
    libldnhncr \
    vendor_lib_rfsa_adsp_libmctfengine_skel_so \
    libmediautils_vendor.vendor \
    libmemunreachable.vendor \
    vendor_lib_rfsa_adsp_libmialgo_basic_cdsp_skel_so \
    vendor_lib_rfsa_adsp_libmialgo_rfs_cdsp_skel_so \
    vendor_lib_rfsa_adsp_libmlawbpostproc_dsp_skel_so \
    libnbaio_mono \
    libnetfilter_conntrack \
    libnfnetlink \
    liboffloadhal \
    libpasn \
    libqcompostprocbundle \
    libqcomvisualizer \
    libqcomvoiceprocessing \
    vendor_lib_rfsa_adsp_libqvr_3dof_tracker_skel_so \
    vendor_lib_rfsa_adsp_libqvr_cam_dsp_driver_skel_so \
    vendor_lib_rfsa_adsp_libqvr_dsp_driver_skel_so \
    libreference-ril \
    libreverbwrapper \
    libril \
    librilutils \
    libsndcardparser \
    libtinycompress \
    vendor_lib_rfsa_adsp_libtracker_6dof_skel_8450_so \
    libvibratorutils.vendor \
    libvisualizer \
    libvolumelistener \
    libwifi-hal \
    libwifi-hal-ctrl \
    libwifi-hal-qcom \
    local_time.default \
    logwrapper_vendor \
    mkshrc_vendor \
    vendor_lib_rfsa_adsp_nearby_napp_header \
    vendor_lib_rfsa_adsp_nearby_so \
    passwd_vendor \
    plat_pub_versioned.cil \
    plat_sepolicy_vers.txt \
    power.default \
    rfs_apq_gnss_hlos_symlink \
    rfs_apq_gnss_ramdumps_symlink \
    rfs_apq_gnss_readonly_firmware_symlink \
    rfs_apq_gnss_readonly_vendor_firmware_symlink \
    rfs_apq_gnss_readwrite_symlink \
    rfs_apq_gnss_shared_symlink \
    rfs_mdm_adsp_hlos_symlink \
    rfs_mdm_adsp_ramdumps_symlink \
    rfs_mdm_adsp_readonly_firmware_symlink \
    rfs_mdm_adsp_readonly_vendor_firmware_symlink \
    rfs_mdm_adsp_readwrite_symlink \
    rfs_mdm_adsp_shared_symlink \
    rfs_mdm_cdsp_hlos_symlink \
    rfs_mdm_cdsp_ramdumps_symlink \
    rfs_mdm_cdsp_readonly_firmware_symlink \
    rfs_mdm_cdsp_readonly_vendor_firmware_symlink \
    rfs_mdm_cdsp_readwrite_symlink \
    rfs_mdm_cdsp_shared_symlink \
    rfs_mdm_mpss_hlos_symlink \
    rfs_mdm_mpss_ramdumps_symlink \
    rfs_mdm_mpss_readonly_firmware_symlink \
    rfs_mdm_mpss_readonly_vendor_firmware_symlink \
    rfs_mdm_mpss_readwrite_symlink \
    rfs_mdm_mpss_shared_symlink \
    rfs_mdm_slpi_hlos_symlink \
    rfs_mdm_slpi_ramdumps_symlink \
    rfs_mdm_slpi_readonly_firmware_symlink \
    rfs_mdm_slpi_readonly_vendor_firmware_symlink \
    rfs_mdm_slpi_readwrite_symlink \
    rfs_mdm_slpi_shared_symlink \
    rfs_mdm_tn_hlos_symlink \
    rfs_mdm_tn_ramdumps_symlink \
    rfs_mdm_tn_readonly_firmware_symlink \
    rfs_mdm_tn_readonly_vendor_firmware_symlink \
    rfs_mdm_tn_readwrite_symlink \
    rfs_mdm_tn_shared_symlink \
    rfs_mdm_wpss_hlos_symlink \
    rfs_mdm_wpss_ramdumps_symlink \
    rfs_mdm_wpss_readonly_firmware_symlink \
    rfs_mdm_wpss_readonly_vendor_firmware_symlink \
    rfs_mdm_wpss_readwrite_symlink \
    rfs_mdm_wpss_shared_symlink \
    rfs_msm_adsp_hlos_symlink \
    rfs_msm_adsp_ramdumps_symlink \
    rfs_msm_adsp_readonly_firmware_symlink \
    rfs_msm_adsp_readonly_vendor_firmware_symlink \
    rfs_msm_adsp_readwrite_symlink \
    rfs_msm_adsp_shared_symlink \
    rfs_msm_cdsp_hlos_symlink \
    rfs_msm_cdsp_ramdumps_symlink \
    rfs_msm_cdsp_readonly_firmware_symlink \
    rfs_msm_cdsp_readonly_vendor_firmware_symlink \
    rfs_msm_cdsp_readwrite_symlink \
    rfs_msm_cdsp_shared_symlink \
    rfs_msm_mpss_hlos_symlink \
    rfs_msm_mpss_ramdumps_symlink \
    rfs_msm_mpss_readonly_firmware_symlink \
    rfs_msm_mpss_readonly_mbnconfig_symlink \
    rfs_msm_mpss_readonly_vendor_firmware_symlink \
    rfs_msm_mpss_readwrite_symlink \
    rfs_msm_mpss_shared_symlink \
    rfs_msm_slpi_hlos_symlink \
    rfs_msm_slpi_ramdumps_symlink \
    rfs_msm_slpi_readonly_firmware_symlink \
    rfs_msm_slpi_readonly_vendor_firmware_symlink \
    rfs_msm_slpi_readwrite_symlink \
    rfs_msm_slpi_shared_symlink \
    rfs_msm_wpss_hlos_symlink \
    rfs_msm_wpss_ramdumps_symlink \
    rfs_msm_wpss_readonly_firmware_symlink \
    rfs_msm_wpss_readonly_vendor_firmware_symlink \
    rfs_msm_wpss_readwrite_symlink \
    rfs_msm_wpss_shared_symlink \
    sensors.dynamic_sensor_hal \
    sh_vendor \
    toolbox_vendor \
    toybox_vendor \
    usb_compositions.conf \
    vendor.display.config@2.0.vendor \
    vendor.qti.audio-adsprpc-service.rc \
    vendor.qti.hardware.AGMIPC@1.0.vendor \
    vendor.qti.hardware.display.allocator-service \
    vendor.qti.hardware.display.composer3-V1-ndk.vendor \
    vendor.qti.hardware.display.demura-V1-ndk.vendor \
    vendor.qti.hardware.display.demura-service \
    vendor.qti.hardware.display.mapper@3.0.vendor \
    vendor.qti.hardware.display.mapper@4.0.vendor \
    vendor.qti.hardware.display.mapperextensions@1.0.vendor \
    vendor.qti.hardware.display.mapperextensions@1.1.vendor \
    vendor.qti.hardware.display.mapperextensions@1.2.vendor \
    vendor.qti.hardware.display.mapperextensions@1.3.vendor \
    vendor.qti.hardware.memtrack-service \
    vendor.qti.hardware.qspa-V1-ndk.vendor \
    vendor.qti.qspa-service \
    vendor.xiaomi.hardware.displayfeature@1.0.vendor \
    vendor_bug_map \
    vendor_compatibility_matrix.xml \
    vendor_file_contexts \
    vendor_hwservice_contexts \
    vendor_mac_permissions.xml \
    vendor_property_contexts \
    vendor_seapp_contexts \
    vendor_sepolicy.cil \
    vendor_service_contexts \
    vibrator.default \
    vndservice \
    vndservice_contexts \
    vndservicemanager \
    wpa_supplicant \
    wpa_supplicant.conf \
    xiaomi.system.hypsys.common-V1-ndk.vendor

# Hypsys system_ext service (official W 4.0.4)
PRODUCT_COPY_FILES += \
    device/xiaomi/muyu/prebuilt/hypsys/bin/hypsys_system:$(TARGET_COPY_OUT_SYSTEM_EXT)/bin/hypsys_system \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/xiaomi.system.hypsys.common-V2-ndk.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/xiaomi.system.hypsys.common-V2-ndk.so \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/libmqsas.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/libmqsas.so \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/miui.mqsas.native-cpp.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/miui.mqsas.native-cpp.so \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/libmisight.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/libmisight.so \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/vendor.xiaomi.hardware.misys.common-V3-ndk.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/vendor.xiaomi.hardware.misys.common-V3-ndk.so \
    device/xiaomi/muyu/prebuilt/hypsys/lib64/vendor.xiaomi.hardware.misys.core-V1-ndk.so:$(TARGET_COPY_OUT_SYSTEM_EXT)/lib64/vendor.xiaomi.hardware.misys.core-V1-ndk.so \
    device/xiaomi/muyu/prebuilt/hypsys/framework/xiaomi.system.hypsys.common-V2-java.jar:$(TARGET_COPY_OUT_SYSTEM_EXT)/framework/xiaomi.system.hypsys.common-V2-java.jar \
    device/xiaomi/muyu/prebuilt/hypsys/etc/permissions/xiaomi.system.hypsys.common-V2-java-permission.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/permissions/xiaomi.system.hypsys.common-V2-java-permission.xml \
    device/xiaomi/muyu/prebuilt/hypsys/etc/vintf/manifest/manifest_hypsys_system.xml:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/vintf/manifest/manifest_hypsys_system.xml \
    device/xiaomi/muyu/prebuilt/hypsys/etc/init/hypsys_system.rc:$(TARGET_COPY_OUT_SYSTEM_EXT)/etc/init/hypsys_system.rc
