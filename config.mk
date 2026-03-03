#
# boot-lite config.mk
# Sets up FIRMWARE_CPPFLAGS for acs/scp_task/bl21 firmware builds
#
PLATFORM_RELFLAGS += -fno-common -ffixed-x18

PF_CPPFLAGS_ARMV8 := $(call cc-option, -march=armv8-a)
PF_NO_UNALIGNED := $(call cc-option, -mstrict-align)
PLATFORM_CPPFLAGS += $(PF_CPPFLAGS_ARMV8)
PLATFORM_CPPFLAGS += $(PF_NO_UNALIGNED)

FIRMWARE_CPPFLAGS += -I$(buildsrc)/include/$(SOC)/
FIRMWARE_CPPFLAGS += -I$(buildsrc)/include/g12/
FIRMWARE_CPPFLAGS += -I$(buildsrc)/include/
FIRMWARE_CPPFLAGS += -I$(buildsrc)/$(BOARDDIR)/firmware
FIRMWARE_CPPFLAGS += -include $(buildtree)/include/config.h
FIRMWARE_CPPFLAGS += -fno-builtin -ffreestanding -nostdinc \
	-isystem $(gccincdir) -pipe $(PLATFORM_CPPFLAGS)

export FIRMWARE_CPPFLAGS
export PLATFORM_CPPFLAGS
