################################################################################
#
# flipbase-sdl3-ttf
#
################################################################################

# Buildroot's sdl3_ttf, built on flipbase-sdl3 instead of its sdl3.
FLIPBASE_SDL3_TTF_VERSION = $(SDL3_TTF_VERSION)
FLIPBASE_SDL3_TTF_SOURCE = $(SDL3_TTF_SOURCE)
FLIPBASE_SDL3_TTF_SITE = $(SDL3_TTF_SITE)
FLIPBASE_SDL3_TTF_DL_SUBDIR = sdl3_ttf
FLIPBASE_SDL3_TTF_LICENSE = Zlib
FLIPBASE_SDL3_TTF_LICENSE_FILES = LICENSE.txt
FLIPBASE_SDL3_TTF_INSTALL_STAGING = YES
FLIPBASE_SDL3_TTF_DEPENDENCIES = flipbase-sdl3 freetype harfbuzz host-pkgconf

FLIPBASE_SDL3_TTF_CONF_OPTS = \
	-DSDLTTF_VENDORED=OFF \
	-DSDLTTF_STRICT=ON \
	-DSDLTTF_SAMPLES=OFF \
	-DSDLTTF_HARFBUZZ=ON \
	-DSDLTTF_PLUTOSVG=OFF

$(eval $(cmake-package))

# The same tarball and license file as sdl3_ttf, so its hash file.
FLIPBASE_SDL3_TTF_HASH_FILES = $(SDL3_TTF_PKGDIR)/sdl3_ttf.hash
