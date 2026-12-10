<p align="center">
  <img src="banner.jpg" alt="Paranoid Android Calcite 17" width="100%">
</p>

Unofficial Paranoid Android (AOSPA Calcite, Android 17) for the Xiaomi 11T Pro (`vili`).

The device, vendor and kernel each live in one repository; there is no
`sm8350-common`. The kernel is built inline with the ROM. Qualcomm HALs come
from AOSPA's own Calcite branches.

## Device

| | |
|---|---|
| Device | Xiaomi 11T Pro (`vili`) |
| SoC | Snapdragon 888 (SM8350) |
| Kernel | Linux 5.4 QGKI, clang 21 |
| Android | 17 (AOSPA Calcite) |

## Repositories

All on the `calcite` branch.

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

See the [manifest README](https://github.com/pa-kxshik/manifest#readme) for
the helper scripts and kernel-only testing.

## Credits

- [Paranoid Android](https://github.com/AOSPA)
- [LineageOS](https://github.com/LineageOS)
- The pa-vili maintainers
- xiaomi-lahaina-devs (Zorix kernel)
- ThankYouMario (`vendor/qcom/common`)
- Lunaris (Dolby)
- AOSP-for-vili (MIUI Camera)
- Banner by reze (@Shemywifee), [Telegram](https://t.me/justanomalii)

Ported commits keep their original authors.

<sub>Unofficial builds, not affiliated with Paranoid Android or Xiaomi.</sub>
