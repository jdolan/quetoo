/*
 * The product table, for the builds that name their product themselves (#1226): MSVC's, whose
 * Quetoo.vs15/src/config.h includes this, and whose Aces configurations define PRODUCT_ACES; and
 * Xcode's, whose workspaces define PRODUCT_QUETOO or PRODUCT_ACES (apple/Products.xcconfig), for
 * which the config.h that configure writes includes this.
 *
 * It spells each product as configure.ac's product table does, which the autotools build reads.
 * Keep the two alike.
 *
 * An Xcode build replaces the product that configure was run for, so each name is undefined
 * first. configure cannot write these #undefs into config.h, which it would turn into #defines.
 */

#undef PRODUCT
#undef PRODUCT_NAME
#undef PRODUCT_SHORT_NAME
#undef PRODUCT_DESCRIPTION
#undef PRODUCT_GAME
#undef PRODUCT_RELEASES
#undef PRODUCT_RELEASE_PREFIX
#undef PRODUCT_DATA_URL
#undef PRODUCT_DATA_REPO
#undef PRODUCT_DATA_ARCHIVE
#undef PRODUCT_DATA_GAMES
#undef PRODUCT_QUETOO_DATA

#if defined(PRODUCT_ACES)
  #define PRODUCT "aces"
  #define PRODUCT_NAME "Aces: Wind in the Wires"
  #define PRODUCT_SHORT_NAME "Aces"
  #define PRODUCT_DESCRIPTION "Free, open-source First World War air combat"
  #define PRODUCT_GAME "aces"
  /* Aces is released beside Quetoo, from the same tag: v1.2.3 and aces-v1.2.3 */
  #define PRODUCT_RELEASES "jdolan/quetoo"
  #define PRODUCT_RELEASE_PREFIX "aces-"
  /* The S3 bucket wickedoldgames-aces-data, to which aces-data publishes its target/ */
  #define PRODUCT_DATA_URL "https://wickedoldgames-aces-data.s3.amazonaws.com"
  #define PRODUCT_DATA_REPO "jdolan/aces-data"
  #define PRODUCT_DATA_ARCHIVE "aces-data.zip"
  #define PRODUCT_DATA_GAMES "aces"
  #define PRODUCT_QUETOO_DATA 0
#else
  #define PRODUCT "quetoo"
  #define PRODUCT_NAME "Quetoo"
  #define PRODUCT_SHORT_NAME "Quetoo"
  #define PRODUCT_DESCRIPTION "Free, open-source arena first-person shooter"
  #define PRODUCT_GAME "default"
  #define PRODUCT_RELEASES "jdolan/quetoo"
  #define PRODUCT_RELEASE_PREFIX ""
  #define PRODUCT_DATA_URL "https://quetoo-data.s3.amazonaws.com"
  #define PRODUCT_DATA_REPO "jdolan/quetoo-data"
  #define PRODUCT_DATA_ARCHIVE "quetoo-data.zip"
  #define PRODUCT_DATA_GAMES "default", "ctf"
  #define PRODUCT_QUETOO_DATA 1
#endif
