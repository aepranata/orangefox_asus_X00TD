# =============================================
#  OrangeFox Build Flags — ASUS X00TD (X00T)
#  fox_12.1 | Kernel 4.19
# =============================================

# === Security ===
export OF_ADVANCED_SECURITY=1

# === UI ===
export OF_SCREEN_H=2160
export OF_STATUS_INDENT_LEFT=48
export OF_STATUS_INDENT_RIGHT=48
export OF_ALLOW_DISABLE_NAVBAR=0

# === Device ===
export TARGET_DEVICE_ALT="ASUS_X00T,ASUS_X00TD,X00TD,X00T"
export PLATFORM_SECURITY_PATCH=2099-12-31

# === Features ===
export FOX_VANILLA_BUILD=1
export OF_DISABLE_MIUI_SPECIFIC_FEATURES=1
export OF_PATCH_AVB20=1
export OF_IGNORE_LOGICAL_MOUNT_ERRORS=1
export OF_SKIP_FBE_DECRYPTION=1
export OF_QUICK_BACKUP_LIST="/data;/system_image;/vendor_image;/boot;"

# === Versioning ===
export FOX_MAINTAINER_PATCH_VERSION=1
export OF_MAINTAINER="aepranata"
export FOX_BUILD_TYPE="Unofficial"
export FOX_VARIANT="X00TD"

# === Binaries ===
export FOX_USE_NANO_EDITOR=1
export FOX_REPLACE_TOOLBOX_GETPROP=1
export FOX_USE_TAR_BINARY=1
export FOX_USE_SED_BINARY=1
export FOX_USE_BASH_SHELL=1
export FOX_ASH_IS_BASH=1
