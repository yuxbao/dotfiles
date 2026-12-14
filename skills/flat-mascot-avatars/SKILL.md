---
name: flat-mascot-avatars
description: Write reusable image-generation prompts for coordinated flat mascot avatars with oversized round heads, black capsule eyes, simple role props, and a charcoal background. Use for creating or refining a matching avatar set.
---

# Flat Mascot Avatars

Fill in the template once per role. Keep the shared face, shape language, background, and crop consistent. Change the main color, hair or headwear silhouette, and one or two recognizable props to distinguish roles. Include each role’s identifying cues in the prompt, even when they appear in a reference image.

## Prompt template

```text
Create one full-bleed 1:1 square character portrait at 1024 × 1024.

Character — {role and attitude}, with {hair or headwear silhouette} in {main color and hex}. Include {one or two simplified role props} near the lower right, away from the eyes. Keep prop surfaces blank.

Face — Make the round head fill roughly 85% of the frame, leaving a hint of shoulders. Give the head {slight tilt}. Use a light flat face, two widely spaced vertical black capsule eyes, and two small pale-pink oval blush marks. Omit the nose, mouth, pupils, eye whites, and eyelashes.

Shapes and color — Build hair, clothing, and props from a few broad, hard-edged color regions with smooth rounded contours. Use one or two flat cel-shading shapes where forms overlap. Fill the open area with uniform dark charcoal {background hex, default #202126}.

Crop — Frame the character emerging from the lower-left. Let the hair or shoulder touch the left edge and the silhouette touch the bottom. Keep both eyes and the identifying cues readable at 32 × 32.

Exclude overall ink outlines, fine hair strands, gradients, realistic lighting, texture, scenery, text, logos, watermarks, and borders.
```

For requested alternatives, vary the head tilt, silhouette, and placement of the largest shadow block. Generate one candidate per image. Check the thumbnail for role recognition and the full-size file for the requested dimensions, crop, and visible lettering. When delivering images, retain the exact prompts, model, dimensions, and selected candidate names.
