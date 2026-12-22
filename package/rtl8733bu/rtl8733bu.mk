################################################################################
#
# rtl8733bu
#
################################################################################

# wirenboard's wb-mainline branch, ported up to Linux 7.4.
RTL8733BU_VERSION = 8b04d201a150755dff15b08ed68c980433f7072e
RTL8733BU_SITE = $(call github,wirenboard,rtl8733bu,$(RTL8733BU_VERSION))
RTL8733BU_LICENSE = GPL-2.0
# No license file; each source has the notice.
RTL8733BU_LICENSE_FILES = os_dep/linux/usb_intf.c
# No bridge extension: nothing here bridges wlan0.
RTL8733BU_MODULE_MAKE_OPTS = CONFIG_RTL8733BU=m CONFIG_BR_EXT=n

$(eval $(kernel-module))
$(eval $(generic-package))
