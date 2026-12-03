################################################################################
#
# flipbase-sdl2-ttf
#
################################################################################

# Buildroot's sdl2_ttf, built on sdl2-compat instead of its sdl2.
FLIPBASE_SDL2_TTF_VERSION = $(SDL2_TTF_VERSION)
FLIPBASE_SDL2_TTF_SOURCE = $(SDL2_TTF_SOURCE)
FLIPBASE_SDL2_TTF_SITE = $(SDL2_TTF_SITE)
FLIPBASE_SDL2_TTF_DL_SUBDIR = sdl2_ttf
FLIPBASE_SDL2_TTF_LICENSE = Zlib
FLIPBASE_SDL2_TTF_LICENSE_FILES = LICENSE.txt
FLIPBASE_SDL2_TTF_INSTALL_STAGING = YES
FLIPBASE_SDL2_TTF_DEPENDENCIES = sdl2-compat freetype host-pkgconf
FLIPBASE_SDL2_TTF_CONF_OPTS = \
	--disable-freetype-builtin \
	--disable-harfbuzz-builtin \
	--disable-harfbuzz \
	--without-x

$(eval $(autotools-package))

# The same tarball and license file as sdl2_ttf, so its hash file.
FLIPBASE_SDL2_TTF_HASH_FILES = $(SDL2_TTF_PKGDIR)/sdl2_ttf.hash
