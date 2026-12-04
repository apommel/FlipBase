################################################################################
#
# rtl8733bu
#
################################################################################

RTL8733BU_VERSION = 2b72111f68d4cfafa27f189761448c61a8b325c8
RTL8733BU_SITE = $(call github,Charliechen114514,rtl8733bu-linux-driver,$(RTL8733BU_VERSION))
RTL8733BU_LICENSE = GPL-2.0
RTL8733BU_LICENSE_FILES = LICENSE
RTL8733BU_MODULE_MAKE_OPTS = CONFIG_RTL8733BU=m

$(eval $(kernel-module))
$(eval $(generic-package))
