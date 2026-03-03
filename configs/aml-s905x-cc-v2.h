/* SPDX-License-Identifier: (GPL-2.0+ OR MIT) */
/*
 * boot-lite firmware config for gxl_p212_v1_ddr4 (aml-s905x-cc-v2)
 * Extracted from board/amlogic/configs/gxl_p212_v1_ddr4.h
 */

#ifndef __BOOT_LITE_GXL_P212_V1_DDR4_H__
#define __BOOT_LITE_GXL_P212_V1_DDR4_H__

/* CPU */
#define CONFIG_CPU_CLK				1200

/* DDR */
#define CONFIG_DDR_CLK				912
#define CONFIG_DDR4_CLK				1080
#define CONFIG_DDR_TYPE				CONFIG_DDR_TYPE_DDR4
#define CONFIG_DDR_CHANNEL_SET			CONFIG_DDR0_RANK0
#define CONFIG_DDR_SIZE				0
#define CONFIG_DDR_FULL_TEST			0

/* Power */
#define CONFIG_VCCK_INIT_VOLTAGE		1120
#define CONFIG_VDDEE_INIT_VOLTAGE		1000
#define CONFIG_VDDEE_SLEEP_VOLTAGE		850

/* Customer */
#define CONFIG_AML_CUSTOMER_ID			0

/* CEC */
#define CONFIG_CEC_OSD_NAME			"AML-S905X-CC-V2"
#define CONFIG_CEC_WAKEUP

/* IR Remote */
#define CONFIG_IR_REMOTE_POWER_UP_KEY_CNT	4
#define CONFIG_IR_REMOTE_USE_PROTOCOL		0
#define CONFIG_IR_REMOTE_POWER_UP_KEY_VAL1	0xe31cdf00
#define CONFIG_IR_REMOTE_POWER_UP_KEY_VAL2	0xe31adf00
#define CONFIG_IR_REMOTE_POWER_UP_KEY_VAL3	0xe348df00
#define CONFIG_IR_REMOTE_POWER_UP_KEY_VAL4	0xe306df00
#define CONFIG_IR_REMOTE_POWER_UP_KEY_VAL5	0xe3f1df00

#endif
