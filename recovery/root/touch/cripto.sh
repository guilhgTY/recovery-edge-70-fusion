mkdir -p /vendor/firmware_mnt
mount -t vfat -o ro /dev/block/by-name/modem$(getprop ro.boot.slot_suffix) /vendor/firmware_mnt
for s in vendor.qseecomd qseecom-service vendor.keymint-qti vendor.gatekeeper_default vendor.keymint-strongbox vendor.weaver_nxp; do
start $s
sleep 1
done
