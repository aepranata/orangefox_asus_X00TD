# =============================================
#  OrangeFox Build Flags — ASUS X00TD (X00T)
#  Kernel 4.19 | Unencrypted Storage
# =============================================

# === Identitas Build ===
export FOX_MAINTAINER_PATCH_VERSION="1"
export OF_MAINTAINER="aepranata"
export FOX_VARIANT="default"

# === Arsitektur ===
export TARGET_ARCH="arm64"

# === Device Codename (support X00T dan X00TD) ===
export TARGET_DEVICE_ALT="X00T"

# === Bukan A/B Device ===
export FOX_AB_DEVICE=0

# === Layar 2160x1080 (18:9) ===
# 18 * 120 = 2160
export OF_SCREEN_H=2160
# Tidak ada notch pada X00TD, jadi tidak perlu OF_STATUS_H
# Rounded corners ringan, tapi opsional
# export OF_STATUS_INDENT_LEFT=48
# export OF_STATUS_INDENT_RIGHT=48

# === Karena Storage UNENCRYPTED, skip semua proses decryption ===
export OF_SKIP_FBE_DECRYPTION=1

# === Non-Xiaomi / Vanilla Build ===
# X00TD bukan Xiaomi, tidak perlu fitur MIUI
export FOX_VANILLA_BUILD=1

# === Patch AVB agar OrangeFox tidak ditimpa stock recovery ===
export OF_PATCH_AVB20=1

# === Quick Backup default partitions ===
export OF_QUICK_BACKUP_LIST="/boot;/system;/vendor;/data;"

# === Tools tambahan (opsional tapi recommended) ===
export FOX_USE_BASH_SHELL=1
export FOX_ASH_IS_BASH=1
export FOX_USE_NANO_EDITOR=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_REPLACE_TOOLBOX_GETPROP=1

# === Flashlight (X00TD punya flash LED) ===
export OF_FLASHLIGHT_ENABLE=1

# === Jangan reset settings setiap flash ===
# export FOX_RESET_SETTINGS=disabled  # uncomment jika tidak mau reset tiap flash

# === Disable fitur yang tidak relevan ===
export OF_DISABLE_MIUI_OTA_BY_DEFAULT=1
export FOX_DELETE_AROMAFM=1           # AromaFM sering bermasalah di device ini

# === Force prebuilt kernel (pakai kernel 4.19 prebuilt) ===
export OF_FORCE_PREBUILT_KERNEL=1
