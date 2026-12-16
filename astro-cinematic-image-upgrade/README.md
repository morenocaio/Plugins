# Astro Cinematic Image Upgrade

A reusable image-enhancement skill focused on professional photographic refinement, controlled HDR-like tonality, natural realism, and strict fidelity to the supplied reference.

## What it does

- Improves detail, texture, sharpness, exposure, contrast, and color accuracy.
- Preserves the original subject, composition, geometry, and perspective.
- Applies a restrained cinematic photographic finish without artificial embellishment.
- Provides astronomy-specific guidance inspired by the visual discipline of NASA, Hubble, and JWST imagery.
- Targets 8K UHD (7680 × 4320) when the image tool supports it.

## Installation

Install this plugin in a compatible agent environment that supports the .claude-plugin/plugin.json manifest and skill directories.

The skill is located at:

skills/astro-cinematic-image-upgrade

## Structure

    astro-cinematic-image-upgrade/
    ├── .claude-plugin/
    │   └── plugin.json
    ├── skills/
    │   └── astro-cinematic-image-upgrade/
    │       ├── SKILL.md
    │       └── references/
    │           ├── HOW_TO_USE.md
    │           └── CREDITS.md
    └── README.md

## Important limitations

8K UHD and native HDR are output targets, not guarantees. Actual output dimensions and encoding depend on the image tool. The skill explicitly prohibits claiming unverified technical capabilities.

## Credits

Concept and visual specifications: **Caio Moreno**.
