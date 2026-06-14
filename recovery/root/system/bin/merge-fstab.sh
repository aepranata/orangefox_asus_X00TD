#!/system/bin/sh

echo >> /system/etc/recovery.fstab
echo >> /system/etc/twrp.flags

cat /system/etc/recovery.fstab.base >> /system/etc/recovery.fstab
cat /system/etc/twrp.flags.base >> /system/etc/twrp.flags

BOOTDEVICE="$(getprop 'ro.boot.bootdevice')"

# Dynamic Partitions
if dd if=/dev/block/by-name/system bs=256k count=1|strings|grep X00TD_dynpart > /dev/null; then
    echo >> /system/etc/recovery.fstab
    cat /system/etc/recovery.fstab.dynpart >> /system/etc/recovery.fstab

    echo >> /system/etc/twrp.flags
    echo "# Super partitions" >> /system/etc/twrp.flags
    cat /system/etc/twrp.flags.super_vendor >> /system/etc/twrp.flags
else
    echo >> /system/etc/twrp.flags
    cat /system/etc/twrp.flags.nondynpart >> /system/etc/twrp.flags
    echo >> /system/etc/twrp.flags
    cat /system/etc/twrp.flags.super_system >> /system/etc/twrp.flags
    cat /system/etc/twrp.flags.super_vendor >> /system/etc/twrp.flags
fi
