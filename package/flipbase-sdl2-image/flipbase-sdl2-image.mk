################################################################################
#
# flipbase-sdl2-image
#
################################################################################

# Buildroot's sdl2_image, built on sdl2-compat instead of its sdl2.
FLIPBASE_SDL2_IMAGE_VERSION = $(SDL2_IMAGE_VERSION)
FLIPBASE_SDL2_IMAGE_SOURCE = $(SDL2_IMAGE_SOURCE)
FLIPBASE_SDL2_IMAGE_SITE = $(SDL2_IMAGE_SITE)
FLIPBASE_SDL2_IMAGE_DL_SUBDIR = sdl2_image
FLIPBASE_SDL2_IMAGE_INSTALL_STAGING = YES
FLIPBASE_SDL2_IMAGE_LICENSE = Zlib
FLIPBASE_SDL2_IMAGE_LICENSE_FILES = LICENSE.txt
FLIPBASE_SDL2_IMAGE_DEPENDENCIES = sdl2-compat jpeg libpng host-pkgconf

# stb_image would take PNG and JPEG over from the system libraries.
FLIPBASE_SDL2_IMAGE_CONF_OPTS = \
	--disable-sdltest \
	--disable-stb-image \
	--disable-avif \
	--disable-jxl \
	--disable-tif \
	--disable-webp

$(eval $(autotools-package))

# The same tarball and license file as sdl2_image, so its hash file.
FLIPBASE_SDL2_IMAGE_HASH_FILES = $(SDL2_IMAGE_PKGDIR)/sdl2_image.hash
