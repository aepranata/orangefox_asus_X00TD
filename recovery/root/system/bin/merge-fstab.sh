#!/system/bin/sh

echo >> /system/etc/recovery.fstab
cat /system/etc/recovery.fstab.base >> /system/etc/recovery.fstab
echo >> /system/etc/twrp.flags
cat /system/etc/twrp.flags.base >> /system/etc/twrp.flags

# Dynamic Partitions
if dd if=/dev/block/by-name/system bs=256k count=1|strings|grep X00TD_dynpart > /dev/null; then
    echo >> /system/etc/recovery.fstab
    cat /system/etc/recovery.fstab.dynpart >> /system/etc/recovery.fstab
else
    echo >> /system/etc/twrp.flags
    cat /system/etc/twrp.flags.nondynpart >> /system/etc/twrp.flags
endif
