bin_PROGRAMS = \
	quemap

noinst_HEADERS = \
	brush.h \
	bsp.h \
	csg.h \
	drawelements.h \
	drawface.h \
	entity.h \
	face.h \
	leakfile.h \
	light.h \
	lod.h \
	manifest.h \
	material.h \
	patch.h \
	points.h \
	polylib.h \
	portal.h \
	qbsp.h \
	qlight.h \
	quemap.h \
	qzip.h \
	texture.h \
	tjunction.h \
	tree.h \
	voxel.h \
	work.h \
	writebsp.h

quemap_SOURCES = \
	brush.c \
	bsp.c \
	csg.c \
	drawelements.c \
	drawface.c \
	entity.c \
	face.c \
	leakfile.c \
	light.c \
	lod.c \
	main.c \
	manifest.c \
	map.c \
	material.c \
	patch.c \
	polylib.c \
	portal.c \
	qbsp.c \
	qlight.c \
	qzip.c \
	texture.c \
	tjunction.c \
	tree.c \
	voxel.c \
	work.c \
	writebsp.c

quemap_CFLAGS = \
	-I$(top_srcdir) \
	-I$(top_srcdir)/src \
	@BASE_CFLAGS@ \
	@CURSES_CFLAGS@ \
	@OBJECTIVELY_CFLAGS@ \
	@SDL3_CFLAGS@

quemap_LDADD = \
	$(top_builddir)/deps/minizip/libminizip.la \
	$(top_builddir)/src/collision/libcollision.la \
	$(top_builddir)/src/net/libnet.la \
	@CURSES_LIBS@ \
	@SDL3_LIBS@
