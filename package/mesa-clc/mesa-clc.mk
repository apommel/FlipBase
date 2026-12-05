################################################################################
#
# mesa-clc
#
################################################################################

# host-mesa3d's shader compilers, linked against the builder image's LLVM.
MESA_CLC_VERSION = $(MESA3D_VERSION)
MESA_CLC_SOURCE = $(MESA3D_SOURCE)
MESA_CLC_SITE = $(MESA3D_SITE)
MESA_CLC_DL_SUBDIR = mesa3d
MESA_CLC_LICENSE = $(MESA3D_LICENSE)
MESA_CLC_LICENSE_FILES = $(MESA3D_LICENSE_FILES)

HOST_MESA_CLC_DEPENDENCIES = \
	host-bison \
	host-flex \
	host-libdrm \
	host-python-mako \
	host-python-pyyaml \
	host-zlib

# LLVMSPIRVLib and SPIRV-Tools come from the system.
HOST_MESA_CLC_CONF_ENV = \
	LLVM_CONFIG=/usr/bin/llvm-config \
	PKG_CONFIG_LIBDIR="$(HOST_DIR)/lib/pkgconfig:$(HOST_DIR)/share/pkgconfig:/usr/lib64/pkgconfig:/usr/share/pkgconfig"

HOST_MESA_CLC_CONF_OPTS = \
	-Dglvnd=disabled \
	-Dgallium-drivers=panfrost \
	-Dvulkan-drivers= \
	-Dtools=panfrost \
	-Dinstall-mesa-clc=true \
	-Dllvm=enabled \
	-Dmesa-clc=enabled \
	-Dprecomp-compiler=enabled \
	-Dplatforms= \
	-Dglx=disabled \
	-Dcpp_rtti=true

define HOST_MESA_CLC_INSTALL_CMDS
	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/compiler/clc/mesa_clc $(HOST_DIR)/bin/mesa_clc
	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/compiler/spirv/vtn_bindgen2 $(HOST_DIR)/bin/vtn_bindgen2
	$(INSTALL) -D -m 0755 $(@D)/buildroot-build/src/panfrost/clc/panfrost_compile $(HOST_DIR)/bin/panfrost_compile
endef

$(eval $(host-meson-package))

# After the eval, which assigns it.
HOST_MESA_CLC_HASH_FILES = $(MESA3D_PKGDIR)/mesa3d.hash
