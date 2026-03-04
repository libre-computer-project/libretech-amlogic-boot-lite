
# build environment
BUILD_FOLDER="build/"
FIP_FOLDER="fip/"
FIP_BUILD_FOLDER="fip/_tmp/"
declare -a BLX_NAME_GLB=("bl2" "bl30" "bl31" "bl32" "bl40" "bl2e" "bl2x")

# variables
declare BOARD_DIR=""
declare CUR_SOC=""

declare FIP_DDR_PARSE="${FIP_FOLDER}/tools/ddr_parse/"

function export_variables() {
	export BUILD_FOLDER
	export FIP_FOLDER
	export CUR_SOC
	export BOARD_DIR
}
