/*
 * Copyright(c) 1997-2001 id Software, Inc.
 * Copyright(c) 2002 The Quakeforge Project.
 * Copyright(c) 2006 Quetoo.
 *
 * This program is free software; you can redistribute it and/or
 * modify it under the terms of the GNU General Public License
 * as published by the Free Software Foundation; either version 2
 * of the License, or (at your option) any later version.
 *
 * This program is distributed in the hope that it will be useful,
 * but WITHOUT ANY WARRANTY; without even the implied warranty of
 * MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.
 *
 * See the GNU General Public License for more details.
 *
 * You should have received a copy of the GNU General Public License
 * along with this program; if not, write to the Free Software
 * Foundation, Inc., 59 Temple Place - Suite 330, Boston, MA 02111-1307, USA.
 */

#include "cg_local.h"

#include <SDL3_image/SDL_image.h>
#include <Objectively/PointerArray.h>

#include "UpdateViewController.h"

#define _Class _UpdateViewController

#define QUETOO_HERO_BASE_URL  "https://quetoo.s3.amazonaws.com/hero-images/"
#define QUETOO_HERO_LIST_URL  "https://quetoo.s3.amazonaws.com/?prefix=hero-images/&delimiter=/"

/**
 * @brief The picture behind the update screen. A module names one of its own, which MUST ship with the
 * engine, as the game's data may be yet to download. Without one, the screen shows Quetoo's hero images.
 */
#ifndef GAME_UPDATE_BACKGROUND
  #define GAME_UPDATE_BACKGROUND NULL
#endif

#pragma mark - Delegates

/**
 * @brief `ThreadFunction` that pre-fetches all hero images synchronously.
 */
static ident fetchHeroImages(Thread *thread) {

	ImageQueue *heroImages = thread->data;

	Data *listData = NULL, *imageData = NULL;

	if ($(cgi.restClient, get, QUETOO_HERO_LIST_URL, NULL, &listData) != 200 || !listData) {
		Cg_Warn("Failed to fetch hero image list");
		release(listData);
		release(heroImages);
		return NULL;
	}

	static const char prefix[] = "<Key>hero-images/";
	static const char suffix[] = "</Key>";

	PointerArray *urls = $(alloc(PointerArray), initWithDestroy, free);

	char *p = (char *) listData->bytes;
	while ((p = Str_Find(p, prefix)) != NULL) {

		p += Str_Length(prefix);
		char *s = Str_Find(p, suffix);
		assert(s);
		*s = '\0';

		if (*p == '\0') {
			p = s + Str_Length(suffix);
			continue;
		}

		char url[MAX_STRING_CHARS];
		const int urlLen = Str_Format(url, sizeof(url), "%s%s", QUETOO_HERO_BASE_URL, p);
		if (urlLen < 0 || (size_t) urlLen >= sizeof(url)) {
			Cg_Warn("Failed to build hero image URL: %s", p);
			p = s + Str_Length(suffix);
			continue;
		}

		$(urls, add, Str_Duplicate(url));
		p = s + Str_Length(suffix);
	}

	release(listData);

	if (urls->count > 1) {
		for (size_t i = urls->count - 1; i > 0; i--) {
			const size_t j = Randomu() % (i + 1);
			void *tmp = urls->elements[i];
			urls->elements[i] = urls->elements[j];
			urls->elements[j] = tmp;
		}
	}

	for (size_t i = 0; i < urls->count && !$(thread, isCancelled) && !$(heroImages, isCancelled); i++) {
		imageData = NULL;
		const char *urlStr = urls->elements[i];
		if ($(cgi.restClient, get, urlStr, NULL, &imageData) == 200 && imageData) {
			Image *image = NULL;

      SDL_Surface *surf = cgi.LoadSurfaceFromData(imageData->bytes, imageData->length);
      if (surf) {
        cgi.BlurSurface(surf, 3);
        image = $$(Image, imageWithSurface, surf);
        SDL_DestroySurface(surf);
      }

			if (image == NULL) {
				image = $$(Image, imageWithBytes, imageData->bytes, imageData->length, 1.f);
			}

			if (image) {
				$(heroImages, add, image);
			}
			release(image);
		} else {
			Cg_Warn("Failed to fetch hero image: %s", urlStr);
		}
		release(imageData);
	}

	urls = release(urls);
	release(heroImages);

	return NULL;
}

#pragma mark - Object

/**
 * @see Object::dealloc(Object *)
 */
static void dealloc(Object *self) {

  UpdateViewController *this = (UpdateViewController *) self;

  if (this->heroImages) {
    $(this->heroImages, cancel);
    release(this->heroImages);
  }

  super(Object, self, dealloc);
}

#pragma mark - ViewController

/**
 * @see ViewController::loadView(ViewController *)
 */
static void loadView(ViewController *self) {

	super(ViewController, self, loadView);

	UpdateViewController *this = (UpdateViewController *) self;

	Outlet outlets[] = MakeOutlets(
		MakeOutlet("slideShow", &this->slideShow),
		MakeOutlet("logo", &this->logo),
		MakeOutlet("progress", &this->progressBar)
	);

	$(self->view, awakeWithResourceName, "ui/main/UpdateViewController.json");
	$(self->view, resolve, outlets);

	self->view->stylesheet = $$(Stylesheet, stylesheetWithResourceName, "ui/main/UpdateViewController.css");
	assert(self->view->stylesheet);

	this->heroImages = $(alloc(ImageQueue), init);
	assert(this->heroImages);

	$(this->logo, setImageWithResourceName, "ui/loading.png");

	const char *background = GAME_UPDATE_BACKGROUND;
	if (background) {
		Image *image = $$(Image, imageWithResourceName, background, 1.f);
		if (image) {
			$(this->slideShow, addImage, image);
		}
		release(image);
	} else {
		$(cgi.threadPool, detach, fetchHeroImages, retain(this->heroImages));
	}
}

#pragma mark - UpdateViewController

/**
 * @fn UpdateViewController *UpdateViewController::init(UpdateViewController *self)
 * @memberof UpdateViewController
 */
static UpdateViewController *init(UpdateViewController *self) {
	return (UpdateViewController *) super(ViewController, self, init);
}

/**
 * @fn void UpdateViewController::setStatus(UpdateViewController *self, const InstallerState status)
 * @memberof UpdateViewController
 */
static void setStatus(UpdateViewController *self, const InstallerStatus *in) {

	Array *images = $(self->heroImages, drain);
	if (images) {
		for (size_t i = 0; i < images->count; i++) {
			Image *image = $(images, objectAtIndex, i);
			$(self->slideShow, addImage, image);
		}
		release(images);
	}

	switch (in->state) {
    case INSTALLER_CHECKING_BIN:
      $(self->progressBar, setLabelFormat, "Checking for updates\u2026");
      $(self->progressBar, setValue, 0.0);
      break;
    case INSTALLER_BIN_AVAILABLE:
      $(self->progressBar, setLabelFormat, "Update available.");
      $(self->progressBar, setValue, 0.0);
      break;
    case INSTALLER_DOWNLOADING_BIN: {
      double pct = 0.0;
      if (in->kbytesTotal > 0) {
        pct = 100.0 * in->kbytesDone / in->kbytesTotal;
      }
      $(self->progressBar, setLabelFormat, va("Downloading update %s\u2026", in->currentFile));
      $(self->progressBar, setValue, pct);
    }
      break;
    case INSTALLER_STAGING_BIN:
      $(self->progressBar, setLabelFormat, "Unpacking update\u2026");
      $(self->progressBar, setValue, 100.0);
      break;
    case INSTALLER_BIN_STAGED:
      $(self->progressBar, setLabelFormat, "Update downloaded.");
      $(self->progressBar, setValue, 100.0);
      break;


		case INSTALLER_CHECKING_DATA:
			$(self->progressBar, setLabelFormat, "Checking game data\u2026");
			$(self->progressBar, setValue, 0.0);
			break;
    case INSTALLER_DOWNLOADING_DATA: {
      double pct = 0.0;
      if (in->kbytesTotal > 0) {
        pct = 100.0 * in->kbytesDone / in->kbytesTotal;
      } else if (in->filesTotal > 0) {
        pct = 100.0 * in->filesDone / in->filesTotal;
      }
      const char *label = va("Downloading game data (%d / %d) %s\u2026", in->filesDone, in->filesTotal, in->currentFile);
      $(self->progressBar, setLabelFormat, label);
      $(self->progressBar, setValue, pct);
    }
      break;
    case INSTALLER_INSTALLING_DATA: {
      double pct = 0.0;
      if (in->kbytesTotal > 0) {
        pct = 100.0 * in->kbytesDone / in->kbytesTotal;
      }
      $(self->progressBar, setLabelFormat, "Installing game data\u2026");
      $(self->progressBar, setValue, pct);
    }
      break;
		case INSTALLER_COMMITTING_DATA:
			$(self->progressBar, setLabelFormat, "Committing game data\u2026");
			$(self->progressBar, setValue, 99.0);
			break;

		case INSTALLER_DONE:
			$(self->progressBar, setLabelFormat, "Game data is up to date.");
			$(self->progressBar, setValue, 100.0);
			break;
		case INSTALLER_ERROR:
			$(self->progressBar, setLabelFormat, in->error);
			$(self->progressBar, setValue, 0.0);
			break;

    default:
      break;
	}
}

#pragma mark - Class lifecycle

/**
 * @see Class::initialize(Class *)
 */
static void initialize(Class *clazz) {

	((ObjectInterface *) clazz->interface)->dealloc = dealloc;

	((ViewControllerInterface *) clazz->interface)->loadView = loadView;

	((UpdateViewControllerInterface *) clazz->interface)->init = init;
	((UpdateViewControllerInterface *) clazz->interface)->setStatus = setStatus;
}

/**
 * @fn Class *UpdateViewController::_UpdateViewController(void)
 * @memberof UpdateViewController
 */
Class *_UpdateViewController(void) {
	static Class *clazz;
	static Once once;

	do_once(&once, {
		clazz = _initialize(&(const ClassDef) {
			.name = "UpdateViewController",
			.superclass = _ViewController(),
			.instanceSize = sizeof(UpdateViewController),
			.interfaceSize = sizeof(UpdateViewControllerInterface),
			.initialize = initialize,
		});
	});

	return clazz;
}

#undef _Class
