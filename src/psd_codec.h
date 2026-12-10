#ifndef XIMAGE_PSD_CODEC_H
#define XIMAGE_PSD_CODEC_H

#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

/*
 * Pure-C Adobe Photoshop PSD (version 1) and PSB (version 2) decoder.
 * Zero external dependencies.
 *
 * Supported color modes:
 *   Bitmap (0), Grayscale (1), Indexed (2), RGB (3), CMYK (4),
 *   Multichannel (7), Duotone (8), Lab (9).
 * Supported bit depths: 1, 8, 16, 32 (HDR float).
 * Supported compressions: Raw (0), RLE PackBits (1), ZIP (2), ZIP + Prediction (3).
 * Also supports embedded JPEG thumbnail extraction (resources 1036 / 1033)
 * and layer compositing fallback when Maximize Compatibility is disabled.
 */

/* Fast O(1) header check for PSD/PSB dimensions (reads only the 26-byte header). */
bool xpsd_read_dimensions_fp(FILE *f, int *out_w, int *out_h);

/*
 * Fast embedded JPEG thumbnail extractor (Image Resources 1036 RGB / 1033 BGR).
 * Returns a malloc'd JPEG byte buffer on success (caller frees), or NULL if none.
 * Also sets out_orig_w/out_orig_h to full document dimensions and out_bgr_swap
 * to true if the JPEG is Photoshop 4.0 BGR-ordered (resource 1033).
 */
uint8_t *xpsd_extract_thumb_jpeg_fp(FILE *f, size_t *out_len,
                                    int *out_orig_w, int *out_orig_h,
                                    int *out_thumb_w, int *out_thumb_h,
                                    bool *out_bgr_swap);

/*
 * Decode full PSD/PSB image to 32-bit pixels (4 bytes/pixel).
 * If output_bgra is true, writes B, G, R, A (Windows XImage layout).
 * If output_bgra is false, writes R, G, B, A (Linux/macOS XLImage layout).
 * On success returns true and allocates *out_pixels via malloc (caller frees).
 */
bool xpsd_decode_fp(FILE *f, bool output_bgra,
                    int *out_w, int *out_h, uint8_t **out_pixels);

#endif /* XIMAGE_PSD_CODEC_H */
