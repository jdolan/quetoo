# Makefile for the app bundle's assembly, code signing, and notarization: Quetoo.app, or Aces.app.
# Requires dylibbundler: https://github.com/auriamg/macdylibbundler
#
# Typical local workflow:
#   make                    # configure, build, install, bundle libs, move assets
#   make sign               # sign with Developer ID (cert must be in Keychain)
#   make dmg                # create distributable DMG
#   make notarize           # notarize and staple DMG (needs APPLE_* env vars)
#
# The bundle is the product's that ../configure was run for, which configure writes to
# ../product.mk: Quetoo.app, or Aces.app for --with-product=aces. `make PRODUCT=aces` configures
# for Aces. The bundle starts from the template here that bears its name, which holds the product's
# icon, and takes the Info.plist that configure writes from Info.plist.in.

CODESIGN_IDENTITY ?= "Developer ID Application: Jay Dolan (C5PXKE9CU5)"

-include ../product.mk

PRODUCT  ?= quetoo

ARCH      = arm64
BUILD     = $(ARCH)-apple-darwin
TARGET    = target
BUNDLE    = $(PRODUCT_SHORT_NAME).app
INSTALL   = $(TARGET)/$(BUNDLE)
BINDIR    = $(INSTALL)/Contents/MacOS
LIBDIR    = $(BINDIR)/lib
MODULEDIR = $(LIBDIR)/quetoo
DATADIR   = $(INSTALL)/Contents/Resources
RPATH     = @executable_path/lib/

SNAPSHOT        = $(TARGET)/$(PRODUCT_SHORT_NAME)-$(BUILD).dmg
VOLUME_NAME     = "$(PRODUCT_SHORT_NAME)"
DMG_ROOT        = $(TARGET)/dmg-root

# configure writes ../product.mk, which names the bundle, so a second make, which reads it, does the rest
all: configure
	$(MAKE) compile pre-install install install-lib move-resources

configure:
	cd .. ; autoreconf -i; ./configure CFLAGS='-g -O2' --prefix=/ --with-product=$(PRODUCT)

compile:
	make -C .. -j$(shell sysctl -n hw.logicalcpu) all

pre-install:
	@test -n "$(PRODUCT_SHORT_NAME)" || { echo "Configure the tree first: make configure"; exit 1; }
	install -d $(INSTALL)/Contents/MacOS/lib $(INSTALL)/Contents/Resources
	cp -r $(BUNDLE)/* $(INSTALL)
	cp Info.plist $(INSTALL)/Contents/Info.plist
	find $(INSTALL) -name .turd -delete

install:
	ln -f -s Contents/MacOS $(INSTALL)/bin
	ln -f -s Contents/MacOS/lib $(INSTALL)/lib
	ln -f -s Contents/Resources $(INSTALL)/share
	make -C .. DESTDIR=$(realpath $(INSTALL)) install
	rm -f $(INSTALL)/bin $(INSTALL)/lib $(INSTALL)/share

# Bundle the dependencies, then collapse the LC_RPATH entries to a single
# $(RPATH). configure embeds an rpath for each Homebrew prefix, and
# dylibbundler rewrites every rpath it finds to the bundle's lib path, so the
# result is a duplicate that dyld refuses to load since macOS 15. See #1065.
#
# dylibbundler (1.0.5) never looks for an @rpath dependency in an absolute
# LC_RPATH, such as those that configure embeds. It asks on stdin for the
# library's directory instead, and once stdin is at its end, it asks forever.
# SDL3_image and SDL3_ttf built without CMAKE_INSTALL_NAME_DIR, which CI and
# ObjectivelyGPU's install.md pass, have @rpath install names, which every file
# that links them records. So first resolve each file's @rpath dependencies
# against its own LC_RPATH, as dyld would, and answer any question that is left
# with quit, so that dylibbundler fails rather than loops.
install-lib:
	@for f in $(BINDIR)/quemap $(BINDIR)/$(PRODUCT) $(BINDIR)/$(PRODUCT)-dedicated \
			$(BINDIR)/quetoo-master $$(find $(MODULEDIR) -name '*.so'); do \
		rpaths=`otool -l "$$f" | awk '$$1 == "path" { print $$2 }'`; \
		otool -L "$$f" | awk 'NR > 1 && $$1 ~ /^@rpath\// { print $$1 }' | \
		while IFS= read -r dep; do \
			for r in $$rpaths; do \
				lib="$$r/$${dep#@rpath/}"; \
				if test -f "$$lib"; then \
					echo "Resolving $$dep in $$f to $$lib"; \
					install_name_tool -change "$$dep" "$$lib" "$$f" || exit 1; \
					break; \
				fi; \
			done; \
		done || exit 1; \
	done
	echo quit | dylibbundler -b \
		-x $(BINDIR)/quemap \
		-x $(BINDIR)/$(PRODUCT) \
		-x $(BINDIR)/$(PRODUCT)-dedicated \
		-x $(BINDIR)/quetoo-master \
		$$(find $(MODULEDIR) -name '*.so' | sed 's/^/-x /') \
		-d $(LIBDIR) -of -p $(RPATH)
	@find $(BINDIR) -type f | while IFS= read -r f; do \
		n=`otool -l "$$f" 2>/dev/null | \
			awk '$$1 == "path" && $$2 == "$(RPATH)" { c++ } END { print c + 0 }'`; \
		while test $$n -gt 1; do \
			echo "Removing duplicate $(RPATH) from $$f"; \
			install_name_tool -delete_rpath $(RPATH) "$$f" || exit 1; \
			n=$$((n - 1)); \
		done; \
	done

# Move non-Mach-O engine assets (UI layouts, shaders, images) out of
# lib/quetoo/ and into Contents/Resources/, preserving the relative path, so
# that lib/quetoo/default/shaders lands in Resources/default/shaders and
# lib/quetoo/default/ui in Resources/default/ui. The engine searches both on
# macOS.
# This leaves only .so plugins under lib/quetoo/, which codesign
# --verify --deep handles cleanly.
move-resources:
	@mkdir -p $(DATADIR)
	@if [ -d "$(MODULEDIR)" ]; then \
		find "$(MODULEDIR)" -mindepth 1 -type f ! -name "*.so" ! -name "*.dylib" \
			| while IFS= read -r src; do \
				rel="$${src#$(MODULEDIR)/}"; \
				dest="$(DATADIR)/$$rel"; \
				mkdir -p "$$(dirname "$$dest")"; \
				mv "$$src" "$$dest"; \
			done; \
		find "$(MODULEDIR)" -mindepth 1 -type d -empty -delete 2>/dev/null || true; \
	fi

# Sign all Mach-O code in the bundle, then seal the bundle.
# lib/quetoo/default/ contains only .so plugins after move-resources, so
# codesign --verify --deep finds no mixed-content issues.
sign:
	find "$(INSTALL)" -type f \( -name "*.dylib" -o -name "*.so" \) \
		-exec codesign --force --timestamp --options runtime \
			--sign $(CODESIGN_IDENTITY) {} \;
	for exe in quemap $(PRODUCT) $(PRODUCT)-dedicated quetoo-master; do \
		bin="$(BINDIR)/$$exe"; \
		if [ -f "$$bin" ]; then \
			codesign --force --timestamp --options runtime \
				--sign $(CODESIGN_IDENTITY) "$$bin"; \
		fi; \
	done
	codesign --force --timestamp --options runtime \
		--sign $(CODESIGN_IDENTITY) $(INSTALL)
	codesign --verify --deep $(INSTALL)

dmg-layout:
	rm -rf "$(DMG_ROOT)"
	mkdir -p "$(DMG_ROOT)"
	cp -R "$(INSTALL)" "$(DMG_ROOT)/"
	ln -s /Applications "$(DMG_ROOT)/Applications"

dmg: dmg-layout
	hdiutil create -volname $(VOLUME_NAME) -srcfolder "$(DMG_ROOT)" \
		-ov -format UDZO $(SNAPSHOT)

# Notarize and staple the DMG.
#
# The app inside is deliberately not stapled separately. Stapling it after the
# image is built would not reach the copy already written into it, and doing it
# properly would mean a second notarization round trip before the image exists.
# It buys nothing in practice: the installer downloads the image itself, so the
# app it extracts carries no quarantine attribute and Gatekeeper never performs
# a full assessment on it.
#
# Requires env vars: APPLE_ID, APPLE_TEAM_ID, APPLE_APP_PASSWORD
notarize: dmg
	xcrun notarytool submit $(SNAPSHOT) \
		--apple-id "$$APPLE_ID" \
		--team-id "$$APPLE_TEAM_ID" \
		--password "$$APPLE_APP_PASSWORD" \
		--wait
	xcrun stapler staple $(SNAPSHOT)

clean:
	rm -rf $(TARGET)/*

.PHONY: all configure compile pre-install install install-lib move-resources \
        sign dmg-layout dmg notarize clean
