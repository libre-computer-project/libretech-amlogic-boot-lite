#!/bin/bash

# these soc use old bl31 code, others use new one
declare -a BL31_OLD_VER_SOC_LIST=("gxb" "gxtvbb" "gxl" "txl")
declare BL31_V1_3_BIN_FOLDER="bl31/bl31_1.3/bin"
declare BL31_V1_0_BIN_FOLDER="bl31/bl31_1.0/bin"

# check use which bl31 build script
function check_bl31_ver() {
	# $1: soc
	# return 1: use bl31 v1.3
	# return 0: use bl31 v1.0
	local -i ver=1
	for soc_list in ${!BL31_OLD_VER_SOC_LIST[@]}; do
	if [ "$1" == "${BL31_OLD_VER_SOC_LIST[${soc_list}]}" ]; then
		ver=0
	fi
	done
	echo "check_bl31_ver soc=$1"
	echo "check_bl31_ver ver=$ver"
	return ${ver}
}

# some soc need use bl31_v1.3
function switch_bl31() {
	# $1: soc
	local bl31_index=0;
	for loop in ${!BLX_NAME[@]}; do
		if [ ${BLX_NAME[$loop]} == ${BLX_NAME_GLB[2]} ]; then
			bl31_index=$loop
		fi
	done
	local version
	check_bl31_ver $1
	version=$?

	if [ ${version} == 1 ]; then
		echo "check bl31 ver: use v1.3"
		BLX_BIN_FOLDER[$bl31_index]=${BL31_V1_3_BIN_FOLDER}
	else
		echo "check bl31 ver: use v1.0"
		BLX_BIN_FOLDER[$bl31_index]=${BL31_V1_0_BIN_FOLDER}
	fi
}
