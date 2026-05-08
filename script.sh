rm -rf .repo/local_manifests/

#repo init
repo init -u https://github.com/crdroid-13-fork/android.git -b 13.0 --git-lfs
echo "=================="
echo "Repo init success"
echo "=================="

#Sync
/opt/crave/resync.sh
echo "============="
echo "Sync success"
echo "============="

# Export
export BUILD_USERNAME=muralivijay
export BUILD_HOSTNAME=crave
echo "======= Export Done ======"

# device,kernel,vendor tree  and xiaomi hardware
git clone --depth=1 https://github.com/muralivijay/kernel_xiaomi_spes.git -b main-a16-sm8250-base kernel/xiaomi/spes
echo "============================"
echo "Spes kernel source clone success"
echo "============================"

git clone --depth=1 https://github.com/muralivijay/android_device_xiaomi_spes.git -b 13.0 device/xiaomi/spes
echo "============================"
echo "Spes devicetree clone success"
echo "============================"

git clone --depth=1 https://github.com/muralivijay/android_vendor_xiaomi_spes.git -b 13.0 vendor/xiaomi/spes
echo "============================"
echo "Spes vendortree clone success"
echo "============================"

git clone --depth=1 https://github.com/LineageOS/android_hardware_xiaomi.git -b lineage-20 hardware/xiaomi
echo "============================"
echo "xiaomi hardware clone success"
echo "============================"

git clone --depth=1 https://gitlab.com/GustavoMends/vendor_GoogleCamera.git -b sg vendor/GoogleCamera
echo "============================"
echo "Gcam clone success"
echo "============================"

git clone --depth=1 https://gitlab.com/crdroidandroid/android-vendor-gapps-spes.git -b 13.0 vendor/gapps
echo "============================"
echo "Gapps clone success"
echo "============================"

rm -rf device/xiaomi/spes/vendorsetup.sh
echo "============================"
echo "Removing vendorsetup file from spes tree"
echo "============================"

rm -rf hardware/google/pixel/kernel_headers/Android.bp
echo "============================"
echo "Removing pixel headers to avoid conflicts"
echo "============================"

rm -rf hardware/lineage/compat/Android.bp
echo "============================"
echo "Removing hardware/lineage/compat to avoid conflicts. done ! Now starting Build envsetup"
echo "============================"

# Set up build environment
. build/envsetup.sh
echo "====== Envsetup Done ======="

# Check keys before procced build
if [ -d "vendor/extra" ]; then
    echo "✓ Keys found for sign build. Proceeding build..."
    lunch lineage_spes-user && mka clean && mka clobber && rm -rf out && mka bacon
else
    echo "✗ Error: keys not found Directory 'vendor/extra'."
    echo "Stopping script execution."
    exit 1
fi
