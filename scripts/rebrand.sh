#!/usr/bin/env bash
set -e

echo "==> Rebranding ROM to InsanityOS & applying gaming/thermal defaults..."

for dir in vendor/lineage vendor/addons; do
  if [ -d "$dir" ]; then
    find "$dir" -type f \( -name "*.mk" -o -name "*.sh" -o -name "*.xml" \) -exec sed -i \
      -e 's/crDroidAndroid/InsanityOS/g' \
      -e 's/crDroid/InsanityOS/g' \
      -e 's/crdroid-/insanityos-/g' {} +
  fi
done

for target in packages/apps/Settings packages/apps/crDroidSettings frameworks/base/packages/SystemUI frameworks/base/core/res; do
  if [ -d "$target" ]; then
    find "$target" -path "*/res/values*/strings.xml" -type f -exec sed -i \
      -e 's/>crDroid</>InsanityOS</g' \
      -e 's/>crDroid Settings</>InsanityOS Settings</g' \
      -e 's/crDroid /InsanityOS /g' {} +
  fi
done

if [ -f "device/xiaomi/alioth/system.prop" ]; then
  cat << 'EOF' >> device/xiaomi/alioth/system.prop

# InsanityOS Gaming & Thermal Defaults
persist.sys.perf.profile=1
ro.vendor.qti.sys.fw.bg_apps_limit=24
persist.device_config.runtime_native_boot.iorap_perfetto_enable=false
debug.sf.enable_hwc_vds=1
EOF
fi

echo "==> InsanityOS rebrand & gaming tuning complete."