rm -rf .repo/local_manifests/

#repo init
repo init -u https://github.com/crdroidandroid/android.git -b 16.0 --git-lfs --no-clone-bundle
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

# device tree
git clone --depth=1 https://github.com/muralivijay/android_device_xiaomi_spes.git -b 16QPR2-GO device/xiaomi/spes
echo "============================"
echo "Spes devicetree clone success"
echo "============================"

# Set up build environment
. build/envsetup.sh
echo "====== Envsetup Done ======="

# Check keys before procced build
if [ -d "vendor/lineage-priv" ]; then
    echo "✓ Keys found for sign build. Proceeding build..."
    lunch lineage_spes-bp4a-user && mka clean && mka clobber && rm -rf out && mka bacon
else
    echo "✗ Error: keys not found."
    echo "Stopping script execution."
    exit 1
fi
