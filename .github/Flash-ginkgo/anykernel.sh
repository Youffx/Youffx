### AnyKernel3 Ramdisk Mod Script
## Lockdown Kernel for Xiaomi Redmi Note 8 (ginkgo / willow)
## Developer: Youffx (@inisahaf) - Telegram

properties() { '
kernel.string=Lockdown Kernel for Xiaomi Redmi Note 8 (ginkgo) by Youffx (@inisahaf)
do.devicecheck=1
do.modules=1
do.systemless=0
do.cleanup=1
do.cleanuponabort=0
device.name1=ginkgo
device.name2=willow
device.name3=
device.name4=
device.name5=
supported.versions=
supported.patchlevels=
supported.vendorpatchlevels=
'; }

## boot shell variables
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching
. tools/ak3-core.sh;

## boot install
if [ -f kernels/Image.gz-dtb ]; then
  mv -f kernels/Image.gz-dtb Image.gz-dtb;
fi;
dump_boot;
write_boot;
