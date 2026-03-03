#!/bin/bash
# boot-lite: No U-Boot build needed

function select_uboot() {
	echo "boot-lite: skipping U-Boot selection"
}

function pre_build_uboot() {
	echo "boot-lite: skipping U-Boot pre-build"
}

function build_uboot() {
	echo "boot-lite: skipping U-Boot build"
}

function uboot_config_list() {
	echo "      ******boot-lite configs******"
	for file in configs/*.sh; do
		echo "          $(basename ${file%.sh})"
	done
	echo "      ***************************"
}

function copy_bl33() {
	# In boot-lite, bl33 (u-boot.bin) is not built here.
	# It will be provided externally by the libretech-builder U-Boot build.
	# For firmware-only builds, a dummy bl33.bin is created.
	if [ ! -f "${FIP_BUILD_FOLDER}bl33.bin" ]; then
		echo "boot-lite: creating dummy bl33.bin for firmware packaging"
		dd if=/dev/zero of=${FIP_BUILD_FOLDER}bl33.bin bs=1024 count=64 2>/dev/null
	fi
}
