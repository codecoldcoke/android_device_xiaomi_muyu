**简体中文** | [English](README.md)

> **AI 处理说明：** 本仓库及文档由 **DeepSeek V4.1 Flash 1214** 整理与处理。

# 小米平板 7 Pro（muyu）设备树

**底包：** 官方 **HyperOS 4.0.4.0.XOYCNXM 国内（国行/CN）fastboot 包**。

本仓库是基于 [PixelOS-muyu/android_device_xiaomi_muyu](https://github.com/PixelOS-muyu/android_device_xiaomi_muyu)（上游 commit `e52da96`，作者 Fechinator）修改的设备树，用于在官方 HyperOS 4.0.4 的 vendor/ODM 和启动链上构建 **LineageOS 24.0 / Android 17**。

- 完整修改列表：[CHANGES.md](CHANGES.md)
- 来源与致谢：[CREDITS.md](CREDITS.md)
- 构建文档、framework 补丁、脚本和 Release：[muyu-lineageos-24](https://github.com/codecoldcoke/muyu-lineageos-24)
- 公共设备树：[android_device_xiaomi_sm8635-common](https://github.com/codecoldcoke/android_device_xiaomi_sm8635-common)
- Vendor 提取说明：[proprietary_vendor_xiaomi_muyu](https://github.com/codecoldcoke/proprietary_vendor_xiaomi_muyu)

## 主要修改

- `device.mk`：VNDK 34、指纹 Soong 配置、键盘/overlay/init、恢复原 599 行产品模块块、显示器 composer/CneApp 模块、Hypsys system_ext 安装项。
- `BoardConfig.mk`：官方 4.0.4 boot/vendor_boot/init_boot/dtbo 预编译；releasekey AVB；`BUILD_BROKEN_VINTF_PRODUCT_COPY_FILES`。
- `lineage_muyu.mk`：`PRODUCT_BUILD_VENDOR_BOOT_IMAGE=false`、设备 overlay、游戏默认 144Hz、型号/指纹属性。
- overlays：刷新率默认/峰值、绿色电池灯、AOSP 软键盘默认显示、自动旋转默认开启。
- sepolicy：为官方 Hypsys system_ext 服务添加 `hypsys_system` coredomain/permissive 策略与文件上下文。
- 官方 4.0.4 固件和 Hypsys 二进制由构建仓库脚本从用户自己的官方底包填充；本仓库不包含专有二进制。

## 设备规格

| 项目 | 规格 |
|---|---|
| 芯片 | Qualcomm SM8635 Snapdragon 8s Gen 3 |
| GPU | Adreno 735 |
| 内存/存储 | 8/12GB RAM；128/256/512GB |
| 屏幕 | 11.2" 3200×2136 144Hz |
| 电池 | 8850mAh |
| 后置 | 50MP 主摄（官方 4.0.4 blobs 只暴露这一颗后置） |
| 前置 | 32MP |
| 出厂系统 | Android 14 / HyperOS |

## 构建与使用

请阅读 [muyu-lineageos-24](https://github.com/codecoldcoke/muyu-lineageos-24) 的构建文档。设备树本身需要配套的官方预编译镜像、官方 4.0.4 vendor blobs、Hypsys 文件与官方 firmware；这些都不在本仓库中。

本项目非 LineageOS/小米官方项目；刷机风险自负。
