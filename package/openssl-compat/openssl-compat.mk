################################################################################
#
# openssl-compat
#
################################################################################

OPENSSL_COMPAT_VERSION = 1.1.1w
OPENSSL_COMPAT_SOURCE = openssl-$(OPENSSL_COMPAT_VERSION).tar.gz
OPENSSL_COMPAT_SITE = https://github.com/openssl/openssl/releases/download/OpenSSL_1_1_1w
OPENSSL_COMPAT_LICENSE = OpenSSL or SSLeay
OPENSSL_COMPAT_LICENSE_FILES = LICENSE

# /etc/ssl for the system's CA certificates; 1.1.1 skips OpenSSL 3's
# providers section when it loads openssl.cnf on its own.
define OPENSSL_COMPAT_CONFIGURE_CMDS
	cd $(@D) && $(TARGET_CONFIGURE_OPTS) ./Configure linux-aarch64 \
		--prefix=/usr --openssldir=/etc/ssl --libdir=lib \
		shared no-tests
endef

define OPENSSL_COMPAT_BUILD_CMDS
	$(TARGET_MAKE_ENV) $(MAKE) -C $(@D) build_libs
endef

# The libraries only: OpenSSL 3 keeps the headers, tools and unversioned names.
define OPENSSL_COMPAT_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/libcrypto.so.1.1 $(TARGET_DIR)/usr/lib/libcrypto.so.1.1
	$(INSTALL) -D -m 0755 $(@D)/libssl.so.1.1 $(TARGET_DIR)/usr/lib/libssl.so.1.1
endef

$(eval $(generic-package))
