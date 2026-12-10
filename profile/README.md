<p align="center">
  <img src="banner.jpg" alt="pa-kxshik: Paranoid Android for the Xiaomi 11T Pro (vili)" width="100%">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Android-17-a58bff?style=for-the-badge&labelColor=0d0b16" alt="Android 17">
  <img src="https://img.shields.io/badge/AOSPA-Calcite-ffcf6e?style=for-the-badge&labelColor=0d0b16" alt="AOSPA Calcite">
  <img src="https://img.shields.io/badge/Device-vili-7fe3ff?style=for-the-badge&labelColor=0d0b16" alt="vili">
  <img src="https://img.shields.io/badge/Kernel-5.4-ff8fb3?style=for-the-badge&labelColor=0d0b16" alt="Kernel 5.4">
</p>

<p align="center">
  <b>Unofficial Paranoid Android (AOSPA Calcite) for the Xiaomi 11T Pro.</b><br>
  One device tree, one vendor tree, one inline kernel.
</p>

---

## About

**pa-kxshik** is home to a unified, minimal bring-up of AOSPA Calcite for the
**Xiaomi 11T Pro** (`vili`). There is no `sm8350-common`: everything the device
needs lives in a single device tree, a single vendor tree and a kernel that is
built inline with the ROM.

The trees follow AOSPA closely. Qualcomm HALs come from AOSPA's own Calcite
branches, and anything that has to differ is forked here with a reason in the
commit message.

## Device

| | |
|---|---|
| **Device** | Xiaomi 11T Pro (`vili`) |
| **SoC** | Qualcomm Snapdragon 888 (SM8350, `lahaina`) |
| **Display** | 6.67" AMOLED, 120 Hz |
| **Kernel** | Linux 5.4 QGKI, built inline with clang 21 |
| **Android** | 17 (AOSPA Calcite) |

## Repositories

| Path | Repository |
|---|---|
| `device/xiaomi/vili` | [device_xiaomi_vili](https://github.com/pa-kxshik/device_xiaomi_vili) |
| `vendor/xiaomi/vili` | [vendor_xiaomi_vili](https://github.com/pa-kxshik/vendor_xiaomi_vili) |
| `kernel/xiaomi/vili` | [kernel_xiaomi_vili](https://github.com/pa-kxshik/kernel_xiaomi_vili) |
| `vendor/qcom/opensource/thermal-hal` | [android_hardware_qcom_thermal](https://github.com/pa-kxshik/android_hardware_qcom_thermal) |
| `vendor/xiaomi/camera` | [proprietary_vendor_xiaomi_camera](https://github.com/pa-kxshik/proprietary_vendor_xiaomi_camera) |
| `vendor/sony/dolby` | [proprietary_vendor_sony_dolby](https://github.com/pa-kxshik/proprietary_vendor_sony_dolby) |
| `packages/apps/LunarisDolby` | [android_packages_apps_LunarisDolby](https://github.com/pa-kxshik/android_packages_apps_LunarisDolby) |
| local manifest | [manifest](https://github.com/pa-kxshik/manifest) |

Every repository uses the `calcite` branch.

## Building

From the root of an AOSPA Calcite source tree:

```bash
mkdir -p .repo/local_manifests
curl -o .repo/local_manifests/vili.xml \
    https://raw.githubusercontent.com/pa-kxshik/manifest/calcite/vili.xml
repo sync -c -j$(nproc --all) --force-sync --no-clone-bundle --no-tags

. build/envsetup.sh
lunch aospa_vili-userdebug
m bacon
```

Helper scripts, migrating from older trees and kernel-only testing are covered
in the [manifest README](https://github.com/pa-kxshik/manifest#readme).

## Principles

- **Unified.** One tree per component, no shared `-common` layers to chase.
- **Close to upstream.** AOSPA and its Calcite HAL branches first; forks only where the device needs them.
- **Credit kept.** Ported commits keep their original author and date.

## Credits

[Paranoid Android](https://github.com/AOSPA) ·
[LineageOS](https://github.com/LineageOS) ·
the original `pa-vili` maintainers ·
xiaomi-lahaina-devs (Zorix kernel) ·
ThankYouMario (`vendor/qcom/common`) ·
Lunaris (Dolby) ·
AOSP-for-vili (MIUI Camera) ·
and everyone whose commits live in these trees.

---

<p align="center">
  <sub>Unofficial builds. Not affiliated with or endorsed by Paranoid Android or Xiaomi.
  Flash at your own risk.</sub>
</p>
