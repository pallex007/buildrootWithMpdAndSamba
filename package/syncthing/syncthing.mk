################################################################################
#
# syncthing
#
################################################################################

SYNCTHING_VERSION = 2.0.14
SYNCTHING_SITE = $(call github,syncthing,syncthing,v$(SYNCTHING_VERSION))
SYNCTHING_LICENSE = MPL-2.0
SYNCTHING_LICENSE_FILES = LICENSE

# Fortæl Buildroot at det er en Go-pakke
SYNCTHING_BUILD_TARGETS = cmd/syncthing

# Sørg for at deaktivere indbygget automatisk opdatering, da det bryder et embedded system
SYNCTHING_TAGS = noupgrade

$(eval $(golang-package))
