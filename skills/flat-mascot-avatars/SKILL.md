---
name: flat-mascot-avatars
description: Write image-generation prompts for coordinated flat chibi mascot avatars with round faces, capsule eyes, simple role cues, and customizable solid backgrounds. Use to create or refine one mascot avatar or a matching set.
---

# Flat Mascot Avatars

Fill in the template once per role. Use the user's requested background color. If matching a set and the user has not specified a background, follow the set's palette. For a new design, choose a solid color that separates clearly from the silhouette. Both light and dark backgrounds work. Use a color name and a hex value when available.

For a set, keep the face proportions, shape language, and crop consistent. Distinguish roles through hair or headwear, the main color, and one simple prop. If the user wants the avatar to feel cuter, use a compact round face, full cheeks, short eyes set low and wide, and a playful head tilt.

## Prompt template

```text
Create one full-bleed 1:1 square chibi anime mascot portrait at {size, e.g. 1024 × 1024}.

Character — {role and attitude}, with {distinctive hair or headwear shape} in {main color}. Include {one simple role prop} near the lower edge. Keep both eyes unobstructed and omit labels on the prop.

Face — Let the oversized round head fill roughly 85% of the square, leaving a hint of shoulders. Give the head {slight tilt}. Use a compact pale round face with full cheeks, two short black capsule eyes spaced low and wide, and two small pink oval blush marks. Omit the nose, mouth, pupils, eye whites, and eyelashes.

Shapes and color — Use broad solid fills with soft rounded contours. Add one or two crisp cel-shadow shapes where forms overlap. Fill the open area with uniform {background color}, with clear contrast around the silhouette.

Crop — Frame the mascot peeking from the lower-left, with the character touching the left and bottom edges. Keep the face and role cue readable at 32 × 32.

Exclude overall ink outlines, fine hair strands, gradients, realistic lighting, texture, scenery, text, logos, watermarks, and borders.
```

Check each result at thumbnail size for expression and role recognition, then check the full image for the requested crop, background, and dimensions. If refining the prompt, change the specific feature that missed. The requested size and background hex guide the model. Record the actual output dimensions and any resizing alongside the exact prompt and model.
