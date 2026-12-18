# The executables are named for the product: quetoo and quetoo-dedicated, or aces and aces-dedicated.
# The dedicated server is the one whose name has -dedicated in it.
if PRODUCT_ACES
bin_PROGRAMS = \
	aces \
	aces-dedicated
else
bin_PROGRAMS = \
	quetoo \
	quetoo-dedicated
endif

MAIN_CFLAGS = \
	-I$(top_srcdir)/src \
	@BASE_CFLAGS@ \
	@OBJECTIVELY_CFLAGS@ \
	@OPENAL_CFLAGS@ \
	@SDL3_CFLAGS@ \
	@SNDFILE_CFLAGS@

MAIN_LDADD = \
	$(top_builddir)/src/client/libclient.la \
	$(top_builddir)/src/server/libserver.la

DEDICATED_LDADD = \
	$(top_builddir)/src/client/libclient_null.la \
	$(top_builddir)/src/server/libserver.la

quetoo_SOURCES = \
	main.c
quetoo_CFLAGS = \
	$(MAIN_CFLAGS)
quetoo_LDADD = \
	$(MAIN_LDADD)

quetoo_dedicated_SOURCES = \
	main.c
quetoo_dedicated_CFLAGS = \
	$(MAIN_CFLAGS)
quetoo_dedicated_LDADD = \
	$(DEDICATED_LDADD)

aces_SOURCES = \
	main.c
aces_CFLAGS = \
	$(MAIN_CFLAGS)
aces_LDADD = \
	$(MAIN_LDADD)

aces_dedicated_SOURCES = \
	main.c
aces_dedicated_CFLAGS = \
	$(MAIN_CFLAGS)
aces_dedicated_LDADD = \
	$(DEDICATED_LDADD)

if APPLE
all-local: $(bin_PROGRAMS)
	@for p in $(bin_PROGRAMS); do dsymutil $$p -o $$p.dSYM || true; done

install-exec-hook:
	@for p in $(bin_PROGRAMS); do cp -Rf $$p.dSYM $(DESTDIR)$(bindir)/$$p.dSYM; done
endif
