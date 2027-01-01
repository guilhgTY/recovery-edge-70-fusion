for i in 1 2 3; do
for m in mmi_annotate mmi_info mmi_relay sensors_class touchscreen_mmi goodix_brl_mmi; do
echo "$i $m" >> /tmp/touch.log
insmod /touch/$m.ko >> /tmp/touch.log 2>&1
done
sleep 2
done
dd if=/dev/zero of=/dev/block/by-name/misc bs=32 count=1
sleep 45
grep -q ' /metadata ' /proc/mounts || mount -t f2fs /dev/block/by-name/metadata /metadata
{ tail -n 300 /tmp/recovery.log; echo ---SVC; getprop | grep init.svc; echo ---DMESG; dmesg | grep -iE 'qsee|keym|gatek|weaver|cripto|linker|avc' | tail -n 150; } > /metadata/fox.log 2>&1
sync
