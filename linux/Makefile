# Makefile for the Linux distributable packages.
# Produces: AppImage-style archive, and <product>-client / <product>-server .deb + .rpm
# Requires: linuxdeploy, fpm, imagemagick
#
# They are the product's that ../configure was run for, which configure writes to ../product.mk:
# quetoo-<build>.tar.gz, quetoo-client and quetoo-server, or aces-<build>.tar.gz, aces-client and
# aces-server for --with-product=aces. Both products' packages install what quetoo/ holds, whose
# files name the product as @PRODUCT@, and the two products' may be installed side by side.

-include ../product.mk

PRODUCT ?= quetoo

ARCH     := $(shell uname -m)
BUILD    := $(ARCH)-pc-linux
TARGET    = target
STAGING   = $(TARGET)/staging
APPDIR          = $(TARGET)/$(PRODUCT_SHORT_NAME).AppDir
APPDIR_CLIENT   = $(TARGET)/$(PRODUCT_SHORT_NAME)-Client.AppDir
APPDIR_SERVER   = $(TARGET)/$(PRODUCT_SHORT_NAME)-Server.AppDir
PKGDIR_CLIENT   = $(TARGET)/pkg-client
PKGDIR_SERVER   = $(TARGET)/pkg-server
VERSION  := $(shell cd .. && git rev-list --count HEAD 2>/dev/null || echo 0)

# Debian uses amd64/arm64; rpm uses the uname names directly.
DEB_ARCH := $(if $(filter x86_64,$(ARCH)),amd64,$(if $(filter aarch64,$(ARCH)),arm64,$(ARCH)))

BINARIES = \
	$(STAGING)/bin/quemap \
	$(STAGING)/bin/$(PRODUCT) \
	$(STAGING)/bin/$(PRODUCT)-dedicated \
	$(STAGING)/bin/quetoo-master

# <product>-client and <product>-server are independent, fully self-contained
# packages that both include <product>-dedicated (a player may want to run a
# local dedicated instance without pulling in the server package's systemd/sudoers
# footprint). They are declared Conflicts of one another below since they'd
# otherwise both try to install the same files under /usr/lib/<product>.
CLIENT_BINARIES = $(PRODUCT) $(PRODUCT)-dedicated
SERVER_BINARIES = $(PRODUCT)-dedicated

# The map compiler and the master server serve every product, and no two packages may install one
# file, so Quetoo's packages alone have them.
ifeq ($(PRODUCT),quetoo)
CLIENT_BINARIES += quemap
SERVER_BINARIES += quetoo-master
endif

METAINFO = $(PRODUCT_APP_ID).metainfo.xml

# Installs a file of quetoo/ with the product's own names in place of its placeholders:
# $(call render,<source>,<destination>,<mode>)
define render
	install -d $(dir $(2))
	sed \
		-e 's|@PRODUCT@|$(PRODUCT)|g' \
		-e 's|@PRODUCT_SHORT_NAME@|$(PRODUCT_SHORT_NAME)|g' \
		-e 's|@PRODUCT_RELEASES@|$(PRODUCT_RELEASES)|g' \
		-e 's|@PRODUCT_RELEASE_PREFIX@|$(PRODUCT_RELEASE_PREFIX)|g' \
		-e 's|@PRODUCT_DATA_REPO@|$(PRODUCT_DATA_REPO)|g' \
		-e 's|@VERSION@|$(VERSION)|g' \
		-e "s|@RELEASE_DATE@|$$(date +%Y-%m-%d)|g" \
		$(1) > $(2)
	! grep -n '@[A-Z_]*@' $(2)
	chmod $(3) $(2)
endef

ARCHIVE     = $(TARGET)/$(PRODUCT)-$(BUILD).tar.gz
DEB_CLIENT  = $(TARGET)/$(PRODUCT)-client_$(VERSION)_$(DEB_ARCH).deb
DEB_SERVER  = $(TARGET)/$(PRODUCT)-server_$(VERSION)_$(DEB_ARCH).deb
RPM_CLIENT  = $(TARGET)/$(PRODUCT)-client-$(VERSION)-1.$(ARCH).rpm
RPM_SERVER  = $(TARGET)/$(PRODUCT)-server-$(VERSION)-1.$(ARCH).rpm

LINUXDEPLOY     = $(TARGET)/linuxdeploy-$(ARCH).AppImage

all: archive deb rpm

configure:
	cd .. && autoreconf -i && ./configure \
		CFLAGS='-g -O2' \
		LDFLAGS='-Wl,-rpath=XORIGIN/../lib' \
		--prefix=/ \
		--with-product=$(PRODUCT)

compile:
	$(MAKE) -C .. all

$(STAGING): compile
	install -d $(STAGING)/bin $(STAGING)/lib $(STAGING)/share
	$(MAKE) -C .. DESTDIR=$(abspath $(STAGING)) install

$(LINUXDEPLOY):
	curl --fail --silent --show-error --location --retry 5 --retry-all-errors \
		-o $@ \
		https://github.com/linuxdeploy/linuxdeploy/releases/download/continuous/linuxdeploy-$(ARCH).AppImage
	chmod +x $@

# ---------------------------------------------------------------------------
# AppDir: populate with our layout under usr/, then let linuxdeploy bundle
# all shared library dependencies and rewrite RPATHs.

$(APPDIR): $(STAGING) $(LINUXDEPLOY)
	rm -rf $(APPDIR)
	install -d $(APPDIR)/usr

	cp -a $(STAGING)/bin   $(APPDIR)/usr/
	cp -a $(STAGING)/lib   $(APPDIR)/usr/
	cp -a $(STAGING)/share $(APPDIR)/usr/

	convert ../src/main/$(PRODUCT).ico[0] $(APPDIR)/$(PRODUCT).png

	ARCH=$(ARCH) LINUXDEPLOY_DISABLE_STRIP=1 $(LINUXDEPLOY) --appimage-extract-and-run \
		--appdir $(APPDIR) \
		$(foreach b,$(notdir $(BINARIES)),--executable $(APPDIR)/usr/bin/$(b)) \
		--desktop-file quetoo/$(PRODUCT_SHORT_NAME).desktop \
		--icon-file $(APPDIR)/$(PRODUCT).png

	# Install the icon at its XDG path so Sys_RegisterDesktopEntry can reference it.
	install -Dm644 $(APPDIR)/$(PRODUCT).png \
		$(APPDIR)/usr/share/icons/hicolor/256x256/apps/$(PRODUCT).png

$(APPDIR_CLIENT): $(STAGING) $(LINUXDEPLOY)
	rm -rf $(APPDIR_CLIENT)
	install -d $(APPDIR_CLIENT)/usr/bin $(APPDIR_CLIENT)/usr/lib $(APPDIR_CLIENT)/usr/share

	for bin in $(CLIENT_BINARIES); do cp -a $(STAGING)/bin/$$bin $(APPDIR_CLIENT)/usr/bin/; done
	install -d $(APPDIR_CLIENT)/usr/lib/quetoo
	for mod in $$(ls $(STAGING)/lib/quetoo); do cp -a $(STAGING)/lib/quetoo/$$mod $(APPDIR_CLIENT)/usr/lib/quetoo/; done

	convert ../src/main/$(PRODUCT).ico[0] $(APPDIR_CLIENT)/$(PRODUCT).png

	ARCH=$(ARCH) LINUXDEPLOY_DISABLE_STRIP=1 $(LINUXDEPLOY) --appimage-extract-and-run \
		--appdir $(APPDIR_CLIENT) \
		$(foreach b,$(CLIENT_BINARIES),--executable $(APPDIR_CLIENT)/usr/bin/$(b)) \
		--desktop-file quetoo/$(PRODUCT_SHORT_NAME).desktop \
		--icon-file $(APPDIR_CLIENT)/$(PRODUCT).png

	install -Dm644 $(APPDIR_CLIENT)/$(PRODUCT).png \
		$(APPDIR_CLIENT)/usr/share/icons/hicolor/256x256/apps/$(PRODUCT).png

$(APPDIR_SERVER): $(STAGING) $(LINUXDEPLOY)
	rm -rf $(APPDIR_SERVER)
	install -d $(APPDIR_SERVER)/usr/bin $(APPDIR_SERVER)/usr/lib $(APPDIR_SERVER)/usr/share

	for bin in $(SERVER_BINARIES); do cp -a $(STAGING)/bin/$$bin $(APPDIR_SERVER)/usr/bin/; done
	cd $(STAGING)/lib/quetoo && for game in */game.so; do \
		install -D $$game $(abspath $(APPDIR_SERVER))/usr/lib/quetoo/$$game; \
	done
	cp -a $(STAGING)/lib/quetoo/licenses $(APPDIR_SERVER)/usr/lib/quetoo/

	ARCH=$(ARCH) LINUXDEPLOY_DISABLE_STRIP=1 $(LINUXDEPLOY) --appimage-extract-and-run \
		--appdir $(APPDIR_SERVER) \
		$(foreach b,$(SERVER_BINARIES),--executable $(APPDIR_SERVER)/usr/bin/$(b))

# ---------------------------------------------------------------------------
# Archive

archive: $(APPDIR)
	tar czf $(ARCHIVE) -C $(APPDIR) --transform 's|^usr|$(PRODUCT)|' usr/

# ---------------------------------------------------------------------------
# .deb / .rpm — reuse the linuxdeploy-bundled AppDir content so we don't
# need a separate library-bundling pass.

PKG_CLIENT = $(PKGDIR_CLIENT)/usr/lib/$(PRODUCT)
PKG_SERVER = $(PKGDIR_SERVER)/usr/lib/$(PRODUCT)

$(TARGET)/.pkg-client-stamp: $(APPDIR_CLIENT)
	rm -rf $(PKGDIR_CLIENT)

	# Install game under private prefix /usr/lib/<product> so that the engine's
	# runtime path detection (strip at /bin/) resolves to /usr/lib/<product>/lib.
	install -d $(PKG_CLIENT)
	cp -a $(APPDIR_CLIENT)/usr/bin $(PKG_CLIENT)/
	cp -a $(APPDIR_CLIENT)/usr/lib $(PKG_CLIENT)/
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-update,$(PKG_CLIENT)/bin/$(PRODUCT)-update,755)
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-status,$(PKG_CLIENT)/bin/$(PRODUCT)-status,755)

	# Desktop integration. The metainfo's <release> is stamped with this
	# build's version/date rather than committed, since it changes every release.
	install -Dm644 quetoo/$(PRODUCT_SHORT_NAME).desktop \
		$(PKGDIR_CLIENT)/usr/share/applications/$(PRODUCT).desktop
	$(call render,quetoo/$(METAINFO),$(PKGDIR_CLIENT)/usr/share/metainfo/$(METAINFO),644)
	install -d $(PKGDIR_CLIENT)/usr/share/icons/hicolor/256x256/apps
	convert ../src/main/$(PRODUCT).ico[0] \
		$(PKGDIR_CLIENT)/usr/share/icons/hicolor/256x256/apps/$(PRODUCT).png

	# Symlinks in /usr/bin pointing at the real binaries under /usr/lib/<product>/bin/.
	# The kernel resolves /proc/self/exe to the real path, so the engine correctly
	# derives lib_dir and data_dir from /usr/lib/<product> regardless of how it was invoked.
	# The RPATH ($ORIGIN/../lib) baked in by linuxdeploy also resolves from the real
	# binary location, so no LD_LIBRARY_PATH wrapper is needed.
	install -d $(PKGDIR_CLIENT)/usr/bin
	for bin in $(CLIENT_BINARIES) $(PRODUCT)-update $(PRODUCT)-status; do \
		ln -sf /usr/lib/$(PRODUCT)/bin/$$bin $(PKGDIR_CLIENT)/usr/bin/$$bin; \
	done

	touch $@

$(TARGET)/.pkg-server-stamp: $(APPDIR_SERVER)
	rm -rf $(PKGDIR_SERVER)

	install -d $(PKG_SERVER)
	cp -a $(APPDIR_SERVER)/usr/bin $(PKG_SERVER)/
	cp -a $(APPDIR_SERVER)/usr/lib $(PKG_SERVER)/

	# Server management: systemd units, start wrapper, default config, update script.
	$(call render,quetoo/usr/lib/systemd/system/quetoo-dedicated@.service,$(PKGDIR_SERVER)/usr/lib/systemd/system/$(PRODUCT)-dedicated@.service,644)
ifeq ($(PRODUCT),quetoo)
	install -Dm644 quetoo/usr/lib/systemd/system/quetoo-master.service \
		$(PKGDIR_SERVER)/usr/lib/systemd/system/quetoo-master.service
endif
	install -Dm644 quetoo/etc/$(PRODUCT)-dedicated/default.cfg $(PKGDIR_SERVER)/etc/$(PRODUCT)-dedicated/default.cfg
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-dedicated-start,$(PKG_SERVER)/bin/$(PRODUCT)-dedicated-start,755)
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-update,$(PKG_SERVER)/bin/$(PRODUCT)-update,755)
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-status,$(PKG_SERVER)/bin/$(PRODUCT)-status,755)
	$(call render,quetoo/usr/lib/quetoo/bin/quetoo-attach,$(PKG_SERVER)/bin/$(PRODUCT)-attach,755)
	$(call render,quetoo/etc/sudoers.d/quetoo,$(PKGDIR_SERVER)/etc/sudoers.d/$(PRODUCT),440)

	# What the package runs when it is installed and removed
	$(call render,quetoo/postinstall.sh,$(TARGET)/postinstall.sh,755)
	$(call render,quetoo/preremove.sh,$(TARGET)/preremove.sh,755)

	install -d $(PKGDIR_SERVER)/usr/bin
	for bin in $(SERVER_BINARIES) $(PRODUCT)-attach $(PRODUCT)-update $(PRODUCT)-status; do \
		ln -sf /usr/lib/$(PRODUCT)/bin/$$bin $(PKGDIR_SERVER)/usr/bin/$$bin; \
	done

	touch $@

# ---------------------------------------------------------------------------
# .deb

deb: deb-client deb-server

deb-client: $(TARGET)/.pkg-client-stamp
	fpm -s dir -t deb \
		-n $(PRODUCT)-client -v $(VERSION) \
		--architecture $(DEB_ARCH) \
		--description "$(PRODUCT_DESCRIPTION)" \
		--url "$(PRODUCT_URL)" \
		--license "GPL-2.0" \
		--maintainer "jdolan <jdolan@jdolan.net>" \
		--depends "libc6 (>= 2.31)" \
		--depends "libstdc++6" \
		--depends "libgl1 | libgles2" \
		--depends "libfreetype6" \
		--depends "libharfbuzz0b" \
		--depends "bash" \
		--depends "curl" \
		--depends "python3" \
		--deb-recommends "$(PRODUCT)-data" \
		--replaces "$(PRODUCT)" \
		--conflicts "$(PRODUCT)" \
		--conflicts "$(PRODUCT)-server" \
		-p $(DEB_CLIENT) \
		-C $(PKGDIR_CLIENT) .

deb-server: $(TARGET)/.pkg-server-stamp
	fpm -s dir -t deb \
		-n $(PRODUCT)-server -v $(VERSION) \
		--architecture $(DEB_ARCH) \
		--description "$(PRODUCT_DESCRIPTION) (dedicated server)" \
		--url "$(PRODUCT_URL)" \
		--license "GPL-2.0" \
		--maintainer "jdolan <jdolan@jdolan.net>" \
		--depends "libc6 (>= 2.31)" \
		--depends "libstdc++6" \
		--depends "screen" \
		--depends "bash" \
		--depends "curl" \
		--depends "python3" \
		--deb-recommends "$(PRODUCT)-data" \
		--config-files /etc/$(PRODUCT)-dedicated/default.cfg \
		--config-files /etc/sudoers.d/$(PRODUCT) \
		--after-install $(TARGET)/postinstall.sh \
		--before-remove $(TARGET)/preremove.sh \
		--replaces "$(PRODUCT)" \
		--conflicts "$(PRODUCT)" \
		--conflicts "$(PRODUCT)-client" \
		-p $(DEB_SERVER) \
		-C $(PKGDIR_SERVER) .

# ---------------------------------------------------------------------------
# .rpm

rpm: rpm-client rpm-server

rpm-client: $(TARGET)/.pkg-client-stamp
	fpm -s dir -t rpm \
		-n $(PRODUCT)-client -v $(VERSION) \
		--architecture $(ARCH) \
		--description "$(PRODUCT_DESCRIPTION)" \
		--url "$(PRODUCT_URL)" \
		--license "GPL-2.0" \
		--maintainer "jdolan <jdolan@jdolan.net>" \
		--depends "glibc >= 2.31" \
		--depends "libstdc++" \
		--depends "mesa-libGL" \
		--depends "freetype" \
		--depends "harfbuzz" \
		--depends "bash" \
		--depends "curl" \
		--depends "python3" \
		--rpm-tag "Recommends: $(PRODUCT)-data" \
		--replaces "$(PRODUCT)" \
		--conflicts "$(PRODUCT)" \
		--conflicts "$(PRODUCT)-server" \
		-p $(RPM_CLIENT) \
		-C $(PKGDIR_CLIENT) .

rpm-server: $(TARGET)/.pkg-server-stamp
	fpm -s dir -t rpm \
		-n $(PRODUCT)-server -v $(VERSION) \
		--architecture $(ARCH) \
		--description "$(PRODUCT_DESCRIPTION) (dedicated server)" \
		--url "$(PRODUCT_URL)" \
		--license "GPL-2.0" \
		--maintainer "jdolan <jdolan@jdolan.net>" \
		--depends "glibc >= 2.31" \
		--depends "libstdc++" \
		--depends "screen" \
		--depends "bash" \
		--depends "curl" \
		--depends "python3" \
		--rpm-tag "Recommends: $(PRODUCT)-data" \
		--config-files /etc/$(PRODUCT)-dedicated/default.cfg \
		--config-files /etc/sudoers.d/$(PRODUCT) \
		--after-install $(TARGET)/postinstall.sh \
		--before-remove $(TARGET)/preremove.sh \
		--replaces "$(PRODUCT)" \
		--conflicts "$(PRODUCT)" \
		--conflicts "$(PRODUCT)-client" \
		-p $(RPM_SERVER) \
		-C $(PKGDIR_SERVER) .

clean:
	rm -rf $(TARGET)

.PHONY: all configure compile archive deb deb-client deb-server rpm rpm-client rpm-server clean
