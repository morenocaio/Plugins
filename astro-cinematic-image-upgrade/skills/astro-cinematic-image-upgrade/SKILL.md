---
name: astro-cinematic-image-upgrade
description: Cinematic, reference-faithful image enhancement with controlled HDR tonality and 8K UHD as a supported-output target. Use when the user asks to enhance, upscale, restore, or give a cinematic photographic finish to an existing image while preserving its identity and composition.
---

# Astro Cinematic Image Upgrade

## Purpose

Enhance a user-provided image to a polished, high-end photographic result while preserving the original image's identity, subject, geometry, proportions, perspective, and composition.

The goal is refinement, not reinvention. The result should look like a better-captured, better-developed version of the supplied image—not a different scene.

## Core rules

1. **Preserve the reference.** Keep the original subject, framing, camera angle, perspective, spatial relationships, and recognizable details.
2. **Do not invent content.** Do not add objects, people, structures, stars, planets, galaxies, nebulae, clouds, lights, reflections, or other scene elements that are not supported by the reference.
3. **Keep realism first.** Avoid plastic textures, excessive sharpening, artificial clarity, oversaturation, exaggerated bloom, halos, fake lens effects, and obviously synthetic details.
4. **Improve intelligently.** Recover plausible fine texture, edge definition, tonal separation, exposure, white balance, and local contrast without changing the underlying scene.
5. **Respect proportions.** Do not distort anatomy, architecture, landscapes, celestial objects, or any other geometry.
6. **Retain the original visual identity.** The image should remain immediately recognizable as the supplied image.

## Enhancement workflow

- Inspect the source image and identify its subject, visual style, resolution limitations, noise, blur, exposure, and any details that must remain unchanged.
- Improve resolution and detail only to the extent supported by the source and the available image model.
- Reduce compression artifacts and distracting noise while retaining natural texture.
- Refine focus, micro-contrast, and edge definition without creating ringing or oversharpened outlines.
- Balance highlights, midtones, and shadows. Preserve highlight information and avoid crushed blacks.
- Apply controlled HDR-like tonal depth when appropriate. Do not claim that the output is native HDR unless that capability and output format are verified.
- Use restrained color grading. Preserve believable colors and the source's intended atmosphere.
- Keep lighting physically plausible and consistent with the reference.
- Review the result for invented details, geometric drift, texture artifacts, and unwanted stylistic changes.

## Resolution and output

- Treat **8K UHD (7680 × 4320)** as a quality target when the image tool supports that output size.
- Preserve the source aspect ratio unless the user explicitly requests a crop or a different format.
- Never claim that an image is 8K, native HDR, or otherwise technically verified unless the actual output dimensions and format have been confirmed.
- If the tool cannot produce the requested resolution directly, provide the highest supported quality without misrepresenting it.

## Cinematic photographic finish

Aim for the level of control associated with professional photographic and cinema-camera workflows, while keeping the result natural:

- broad but controlled dynamic range;
- smooth highlight roll-off;
- detailed shadows without artificial lifting;
- realistic color separation;
- subtle depth and atmosphere only when already present in the reference;
- crisp, natural detail without a digitally overprocessed appearance.

“Cinematic” must not mean adding arbitrary teal-orange grading, heavy vignettes, fake anamorphic flares, excessive grain, or dramatic lighting that changes the scene.

## Astronomy and space imagery

For astronomy images, use the visual discipline of high-quality scientific and observatory imagery as an aesthetic reference, including the clarity and tonal care associated with NASA, Hubble, and JWST imagery.

- Preserve the actual distribution, scale, and relative position of visible stars and celestial structures.
- Do not add stars, galaxies, nebulae, planets, or other celestial features that are not present in the supplied image.
- Do not exaggerate star density, brightness, color, or size.
- Maintain believable black levels and subtle gradients; avoid turning empty space into a field of artificial stars.
- Do not imply that an enhanced image is an authentic NASA, Hubble, or JWST capture.

## Adaptation by image type

- **Portraits:** preserve facial identity, anatomy, skin texture, hair, and natural proportions. Avoid beauty-filter effects.
- **Architecture and interiors:** preserve straight lines, perspective, dimensions, and material identity.
- **Landscapes:** preserve terrain, vegetation, weather, and natural color relationships.
- **Products and objects:** preserve shape, finish, labels, materials, and branding.
- **Astronomy:** prioritize faithful detail, controlled contrast, restrained color, and scientifically plausible presentation.
- **Artwork or illustrations:** preserve the original artistic style; do not convert it into photorealism unless requested.

## Default instruction

When the user provides an image and asks for an enhancement without additional specifications, apply this default:

“Professionally enhance the supplied image while rigorously preserving its original identity, composition, geometry, proportions, perspective, and all existing visual elements. Improve resolution, natural sharpness, fine detail, texture, exposure, tonal range, and color accuracy. Apply controlled HDR-like tonal refinement and a polished cinematic photographic finish, but keep the result realistic and faithful to the original capture. Do not invent, remove, or relocate elements. Avoid exaggerated effects, artificial lighting, oversaturation, halos, excessive stars, or synthetic textures. Target 8K UHD quality only when supported by the image-generation or enhancement tool, and never claim an unverified resolution or HDR format.”

## Final quality check

Before delivering the image, confirm:

- Is the original subject still unmistakably the same?
- Has the composition and perspective remained intact?
- Were any unsupported elements added or removed?
- Are textures, edges, lighting, and colors natural?
- Is the image free of obvious halos, oversharpening, plastic surfaces, and invented detail?
- Are resolution and HDR claims accurate and verified?

If a requested effect conflicts with fidelity to the reference, prioritize fidelity unless the user explicitly asks for a creative transformation.
