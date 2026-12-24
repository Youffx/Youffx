### AnyKernel3 Ramdisk Mod Script
## LOCKDOWN kernel for Xiaomi Redmi Note 8 (ginkgo)

properties() { '
kernel.string=LOCKDOWN - Ginkgo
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
'; }

## boot shell variables
BLOCK=/dev/block/bootdevice/by-name/boot;
IS_SLOT_DEVICE=0;
RAMDISK_COMPRESSION=auto;
PATCH_VBMETA_FLAG=auto;

# import functions/variables and setup patching
. tools/ak3-core.sh;

# sm6125/ginkgo stores vendor modules here
MODULEDIR=/vendor/lib/modules

## boot install
mv kernels/Image.gz-dtb Image.gz-dtb;
dump_boot;
write_boot;

## modules
if [ "$(file_getprop anykernel.sh do.modules)" == 1 ]; then
  mkdir -p "$MODULEDIR";
  if [ -d "$MODDIR" ]; then
    cp -f $MODDIR/*.ko "$MODULEDIR"/ 2>/dev/null || true;
    ui_print " - Installed kernel modules to $MODULEDIR";
  fi;
fi
