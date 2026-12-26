# R7: Art direction (zero budget, art scripted in Blender)

Date of all checks: **2026-12-26**. No art was made. Blender was not started. Nothing was downloaded.

**How to read the source marks**
- **[page]** = I opened the page. Most pages were read through a tool that summarises them.
- **[saw]** = I opened the page in a browser and looked at the pictures myself.
- **[search]** = I only saw a search summary.
- **[manual]** = I read the Blender manual or Python reference **from the copy that comes with our Blender tools**, not from the website. The website blocks automatic reading. This copy seems older than 5.3, so check every property name with `hasattr()` before use.
- **[mine]** = my own judgement or my own starting number. It is not a fact. The test room must prove it.

---

## 1. Summary

**Chosen style: "Storybook dollhouse".**

1. We look straight at one wall of the room, like a small theatre stage. Landscape screen.
2. The room is real 3D in Blender, but it renders to flat 2D pictures for Unity.
3. Surfaces have soft colour gradients in 2–3 tones. No shiny plastic. No photo textures.
4. Every object has a dark **plum** outline. Never pure black.
5. Shadows are blue-violet. Light is warm. Rooms are bright.
6. Big, chunky, slightly crooked furniture. Few objects. Each one is easy to tap.
7. Strong wallpaper and floor patterns give richness at almost no cost.
8. The ghost is the brightest thing in the room: pale mint light, and see-through.
9. The detective is an adult. We see them small, from behind, or as a small portrait with a very simple face.
10. The UI looks like a detective's case file: cream paper, plum outline, raised brass buttons.

**Why:** the closest rivals already sell this view. Ghost Case and Cube Escape both show a flat, front-on room with a few large outlined objects (section 2). Those rooms are mostly boxes, cylinders and patterns, and a script can build boxes, cylinders and patterns. Agent A shows that simple 3D rooms with gradients can look expensive.

**The 5 biggest risks**

| # | Risk | What we do |
|---|---|---|
| 1 | It looks like raw 3D: plastic, empty, too straight | Rules 1–12 in section 3. Test room first (section 9). Stop if it fails |
| 2 | Characters look cheap | Few people on screen. No large talking faces. Ghosts carry the emotion (section 5) |
| 3 | It looks like a copy of Ghost Case | Our own things: colour gradients, plum line, violet shadows, mint ghost light, warm lamps. Never copy its rooms or its detective |
| 4 | The PC cannot render it. The graphics chip is an **Intel UHD 620**, which shares the 8 GB of system memory [mine: I read this from Windows] | Small settings, one render at a time, Unity closed (section 4) |
| 5 | Free packs look like toys, or do not match | Use them as raw shapes only. Our material, bevel and outline go on everything. Story items are always our own |

**One honesty point for the director.** This art is made by an AI agent that writes code. It is not made by an image generator, but players may still call it "AI art". Never write "hand-painted" or "no AI" in the store. Google Play has a declaration for AI-made store pictures (see `R2_policies.md`). Check whether our store pictures must be declared.

---

## 2. Style comparison and choice

### A. Isometric low-poly diorama

- **Real games:** [Tiny Room Stories](https://store.steampowered.com/app/1259640/) [saw]. A cut-away room floats on a plain grey background. Flat colours, one clear light direction, hard shadows, no outlines. It has 829 Steam reviews, "Very Positive". [Monument Valley](https://play.google.com/store/apps/details?id=com.ustwo.monumentvalley&hl=en&gl=US) [page] is another isometric example.
- **Why it reads well on a phone:** the whole room is visible in one look. The empty background makes the room stand out.
- **What makes it look cheap [mine]:** grey default light, thin walls, empty floors, all edges sharp.
- **Hard to script?** Easy. Best match for free low-poly packs.
- **Problems for us [mine]:**
  - A full room is small on the screen, so each object is small. Tiny objects are a known complaint (see `R3_game_teardowns.md`).
  - Two walls are missing. Tiny Room Stories solves this by letting the player rotate the room ([MobyGames](https://www.mobygames.com/game/145675) [search]). For flat pictures we would need up to 4 renders per room.
  - Characters must be drawn from a high angle. That is harder.
  - It feels like a model, not like a place. Less spooky.

### B. Front-on dollhouse room with outlines (chosen)

- **Real games:**
  - [Ghost Case](https://store.steampowered.com/app/4883150/) [saw]. One screenshot has a clock shelf, a desk, a boarded window and a bed. That is almost the whole room. Thick dark lines. A few dusty colours (cream, red, teal). A large, soft light shape on the wall.
  - [Cube Escape Collection](https://play.google.com/store/apps/details?id=air.com.RustyLake.CubeEscapeCollection&hl=en&gl=US) [saw]. One screenshot has only a chest of drawers, a clock, a small table, a telephone and a plant. The strong wallpaper does most of the work.
  - [Haunted Laia](https://play.google.com/store/apps/details?id=air.com.darkdome.haunted.laia&hl=en&gl=US) [saw]. Same method.
- **Why it reads well on a phone:** objects are large, seen from their clearest side, and separated by lines.
- **What makes it look cheap [mine]:** lines with the same thickness everywhere, perfectly straight shapes, a bare wall, objects that float with no shadow, one flat grey light.
- **Hard to script?** Medium. Straight views hide simple geometry well. Outlines need testing.
- **A Blender example exists:** the [Spiral Atlas house pack](https://spiralatlas.itch.io/visual-novel-house-backgrounds-complete) [saw] is made in Blender and Clip Studio Paint. Its files include separate lines, toon render, flat colours and white soft shading. **Warning:** its final look had a human paint step. We do not have that.

### C. Flat-shaded storybook or paper look with gradients

- **Real games:**
  - [Agent A](https://store.steampowered.com/app/801480/) [saw]. "Overwhelmingly Positive", 2,023 English reviews. Simple 3D furniture, soft gradients, large light shapes, almost no lines.
  - [Old Man's Journey](https://store.steampowered.com/app/581270/) [saw small pictures only]. Soft storybook look, tagged "Hand-drawn".
  - [Lumino City](https://store.steampowered.com/app/205020/) [saw small pictures only]. The store page says it is made by hand from paper, card and small lights.
- **How Agent A does it** ([developer article](https://gamedeveloper.com/art/creating-the-agent-a-art-style-in-unity) [page]): gradients are tiny textures stretched over each face. Each face can have its own gradient. Usually one directional light. Ambient light is mid-grey, sometimes a little warm. Models are built in Blender. Artists sketch in 2D first.
- **Why it reads well on a phone:** clean shapes and clear light and dark areas.
- **What makes it look cheap [mine]:** without lines, weak colour choices show at once. Objects melt into the wall. It needs a very good colour eye.
- **Hard to script?** Medium for shapes. **High for colour**, because there is no human painter.

### Comparison (my scores, 1 = bad, 5 = good)

| | A. Isometric | B. Dollhouse + lines | C. Storybook, no lines |
|---|---|---|---|
| Large, tappable objects | 2 | 5 | 4 |
| Easy to script | 5 | 4 | 3 |
| Safe if colours are not perfect | 3 | 4 | 2 |
| Cozy-spooky mood | 3 | 5 | 4 |
| Works as flat 2D layers | 2 | 5 | 4 |
| Looks different from rivals | 3 | 2 | 5 |
| **Total** | **18** | **25** | **22** |

### Decision

**Use B as the base, and take the gradients and light shapes from C.** The outline protects readability. The gradients and coloured light give us our own look.

The one open question is how strong the outline should be. The test room renders three versions: full line, thin line, no line. The best one at phone size becomes the rule.

**Fallback:** if B fails the test twice, build the same room as A (isometric, no lines). It is the easiest look for scripted 3D.

---

## 3. The "not cheap" rulebook

Numbers are **[mine]** unless a source is given. They are starting values for the test room. All pixel numbers are for a picture 1080 pixels high.

### Shape

1. **No sharp edges.** Every object gets a Bevel modifier. Furniture: width 0.015–0.03 m, 2–3 segments, limit by angle. Small items: 0.004–0.01 m. Large visible bevels are also advised in this [80.lv article](https://80.lv/articles/creating-visual-interest-in-low-poly-artworks) [page].
   - The **Bevel shader node does not work in EEVEE** ([node support](https://docs.blender.org/manual/en/latest/render/eevee/limitations/nodes_support.html) [manual]). Use the modifier.
2. **Nothing perfectly straight or equal.** Rotate furniture parts by 0.3–1.5°. Taper legs. Change sizes by ±3–8%. Books: change height, depth, lean and colour. Use a fixed random seed, so each render is the same. "Removing uniformity" is a tip in the same 80.lv article.
3. **Chunky, but adult.** Make parts 20–40% thicker than real life. Keep normal adult furniture height: seat 0.45 m, table 0.75 m, door 2.0–2.1 m. No balloon shapes, no big eyes, no candy colours.
4. **Build from separate parts.** A drawer front, a handle and a frame are separate meshes. Each part gets its own outline. This gives inside lines for free.
5. **Every surface has a second level of detail.** Skirting board, picture rail, door frame, table lip, drawer gap, curtain folds. No plain box may stay in the picture.

### Colour

6. **Use only the palette.** No other colours, except for a story reason.

| Role | Light | Base | Shadow |
|---|---|---|---|
| Wall (sage teal) | `#A9CBC2` | `#8DB5AE` | `#5F8296` |
| Floor (honey wood) | `#E2B27F` | `#C98F5E` | `#8A5A60` |
| Furniture (red-brown wood) | `#B5694A` | `#8E4B3C` | `#5A3148` |
| Cloth and paper (cream) | `#FFF3DC` | `#F6E7C8` | `#C9A9A6` |

| Accent | Hex | Use |
|---|---|---|
| Outline plum | `#2B2140` | All lines and all dark text. Never `#000000` |
| Brick red | `#C94A32` | Main focus object. Small areas |
| Mustard | `#E3A93B` | Brass, locks, buttons |
| Lamp glow | `#FFC76B` | Warm light |
| Moon light | `#9DB7FF` | Windows, cool rim light |
| Ghost mint | `#A8FFE6` | **Only** ghosts and ghost traces |
| UV violet | `#B26BFF` | **Only** the UV tool |

7. **Shadows change colour, not only brightness.** Shadow colours move toward blue-violet. No grey and no black shadows. Warm highlights with cool shadows are advised in [this article](https://gamedeveloper.com/design/how-to-make-low-poly-look-good) [page].
8. **60 / 30 / 10.** About 60% wall and floor colours, 30% furniture, 10% accents.
9. **Check brightness, not only colour.** I calculated these values (L*: 0 is black, 100 is white). Wall 71, floor 64, furniture 40, cream 92, brick red 49, mustard 73, ghost mint 94.
   - Mustard and the wall are almost the same brightness. **Never put a mustard item directly on the wall.** Put it on dark wood.
   - Brick red and the furniture wood are also close (49 and 40). **Put red items on the wall, on cream cloth or under the lamp, not on plain wood.**
   - A tappable item must differ from what is behind it by at least 20 L*.
   - Test: change the picture to grey. All important objects must still be visible.
10. **Bright room rule.** The average L* of a normal room picture should be 55–70. Less than 5% of the pixels may be darker than L* 15, not counting outlines. Night rooms: average at least 40, with blue light and warm lamps.

**One palette per case.** Keep the plum line, cream, ghost mint, UV violet and lamp glow. Change the wall, and one accent. Example wall sets (light / base / shadow):

| Case mood | Wall set | Accent |
|---|---|---|
| Tutorial, office | sage teal (above) | brick red `#C94A32` |
| Old theatre | lilac `#C9BEDD` / `#A99BC4` / `#71669A` | mustard `#E3A93B` |
| Seaside hotel | pale blue `#B9D3E6` / `#95B6D0` / `#6480A6` | brick red `#C94A32` |
| Greenhouse, garden house | olive `#D7D9A8` / `#B9BE86` / `#7A8A82` | plum pink `#7A4B7F` |
| Bakery, farmhouse | wheat `#F0D3A0` / `#DDB377` / `#9C7676` | bottle green `#3D7C5F` |

### Light

11. **Four lights, always the same plan.**

| Light | Job | Colour | Strength compared with key |
|---|---|---|---|
| Key (Sun or large Area), from top left, about 45° | Makes the clear light side. The only light with important shadows | warm `#FFE2B8` | 1.0 |
| Fill (large Area near camera), no shadow | Stops dark holes | violet `#8C86C8` | 0.35 |
| Rim (Area from top right, behind objects) | Light edge that separates objects from the wall | moon `#9DB7FF` | 0.5 |
| Lamp (Point light in the scene) | Cozy spot near the focus object | `#FFC76B` | 0.6, local |

   - A Blender Studio project also used mostly **one shadow-casting key light**, with fake colour bounces ([blog](https://studio.blender.org/blog/shading-and-rendering-of-wing-it) [search; the page did not open]).
   - **Light linking** works in EEVEE since 4.3 ([history page](https://docs.blender.org/manual/en/latest/getting_started/about/history.html) [manual]). Use it only when the rim light spoils the wall. Start without it.
12. **One large light shape on the wall.** For example, a soft window shape or a lamp cone. Ghost Case and Agent A both do this [saw]. It fills an empty wall at no cost.
13. **Contact shadows are required.** Each object must darken the place where it touches the floor or wall. Use the Ambient Occlusion node (recipe in section 4), distance 0.15–0.4 m. Baked ambient occlusion also gave Monument Valley its "chunky" feel ([article](https://gamedeveloper.com/design/making-the-impossible-possible-in-i-monument-valley-i-) [page]).
14. **Fog without volumes.** Do not use volumetrics. They use more video memory as steps go up ([API](https://docs.blender.org/api/current/bpy.types.SceneEEVEE.html) [manual]). Use see-through gradient planes as light rays, as advised by the 80.lv article above. Moving mist and dust are done in Unity.

### Outline

15. **Outside line: 5 px on objects the player can use, 3 px on background objects.** The colour is plum. For very light objects (curtains, paper), use a softer brown-violet `#5A3148`.
16. **Lines are never the only detail.** If the picture looks empty without lines, the light and colour are not finished.

### Composition and clutter

17. **One focal point per room.** It has the strongest brightness contrast, the warm lamp and the red accent. Choose it before building. Place it about one third from the left or right.
18. **Object count.** 4–6 large objects, 6–10 medium objects, and at most 12 small groups. At most 8 tappable things. Group the small things: three books are one group. Keep about 30% of the wall calm.
19. **Three depths.** A dark, simple shape near the front edge (chair back, plant), then the main objects, then the wall and window view.
20. **Phone size rule.**
    - Google advises touch areas of at least 48×48 dp, about 9 mm, with 8 dp between them ([help page](https://support.google.com/accessibility/android/answer/7101858) [search]).
    - My arithmetic for a 6-inch 20:9 phone: the screen is about 63 mm high, so 9 mm is about **155 px** of 1080.
    - Tap area: at least **150×150 px**. Visible size of an important item: at least **100 px** on its long side.
    - At our camera distance, 100 px is about 0.25 m. A real key is 0.06 m. So **small clues must be 2–4 times larger than life**, or sit inside a larger tappable object with a close-up view.
21. **Close-up views.** Each drawer, desk or box with a puzzle gets its own close-up render. It needs its own detail. Never enlarge the room picture.

### Surface

22. **Pattern on large surfaces.** Wallpaper, floor boards, rugs and tiles. Use low contrast: 4–8 L* between pattern colours. Cube Escape shows how much wallpaper helps [saw].
23. **Paint feeling.** Add soft large noise (3–6% brightness change) and a vertical gradient (top 8–12% lighter) to each material. No small grain. No scratches everywhere.
24. **No plastic shine.** No glossy highlight on wood, wall or cloth. Only glass, brass and glaze get one small, hard highlight.

### Finish

25. **Do not bake glow or vignette into room pictures.** They change pixels far from the object, so the picture patches in section 4.6 would not match. Add glow, vignette, dust and mist in Unity.
26. **Colour view must be "Standard".** AgX changes strong colours to look like film. Standard is often used for non-realistic work ([manual](https://docs.blender.org/manual/en/latest/render/color_management/displays_views.html) [manual]). With Standard, our hex colours stay correct.
27. **Judge at phone size only.** Make the picture about 14 cm wide on the screen. Look for 3 seconds. Say what the focal point is. If the answer is wrong, change the light first, then the colours, then the objects.

---

## 4. Blender setup

### 4.1 What changed in Blender 5.x that matters for us

| Version | Change | Source |
|---|---|---|
| 5.0 | Engine name is `BLENDER_EEVEE` again (it was `BLENDER_EEVEE_NEXT`) | [5.0 Python notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.0/python_api.md) [page] |
| 5.0 | `scene.node_tree` is gone. Use `scene.compositing_node_group` | same [page] |
| 5.0 | `use_nodes` on scene, world and material does nothing now. It is removed in 6.0 | same [page] |
| 5.0 | AO distance moved to `view_layer.eevee.ambient_occlusion_distance` | same [page] |
| 5.0 | File Output node uses `directory`, `file_name`, `file_output_items`. The old names are gone | same [page] |
| 5.0 | The Composite node is gone. Use Group Output with a Color socket first | [5.0 compositor notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.0/compositor.md) [page] |
| 5.1 | Shader to RGB handles transparency. EEVEE uses less texture memory | [5.1 EEVEE notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.1/eevee.md) [page] |
| 5.2 | AO and fast GI were fixed. **Old tutorials may look different or darker** | [5.2 EEVEE notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.2/eevee.md) [page] |
| 5.3 | New Material Lighting nodes: Light Accumulation, Light Info, Light Evaluation, Shadow Raycast. The notes say they are useful for toon shading | [5.3 EEVEE notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.3/eevee.md) [page] |
| 5.3 | Vulkan is the default on Windows | same [page] |
| 5.3 | The compositor is now a stack of effects. Bloom is a ready-made effect | [5.3 compositor notes](https://projects.blender.org/blender/blender-developer-docs/raw/branch/main/docs/release_notes/5.3/compositor.md) [page] |

**Warning for scripts:** most toon tutorials are for Blender 2.8–4.x. Their API calls often fail in 5.3.

**Which toon method?** Start with **Shader to RGB**. It is older and well documented. The 5.3 nodes may be better, but I found no written node setup for them. An [80.lv article](https://80.lv/articles/how-to-build-an-anime-toon-shader-with-blender-5-3-s-lighting-nodes) [page] only names the nodes and points to a video.

### 4.2 Render settings (low memory)

Property names and defaults come from the [SceneEEVEE reference](https://docs.blender.org/api/current/bpy.types.SceneEEVEE.html) [manual]. The chosen values are [mine].

```python
s = bpy.context.scene
s.render.engine = 'BLENDER_EEVEE'
s.render.resolution_x, s.render.resolution_y = 2400, 1080
s.render.resolution_percentage = 50        # drafts; 100 for final
s.view_settings.view_transform = 'Standard'
e = s.eevee
e.taa_render_samples = 16                  # drafts 16, final 64 (64 is the default)
e.use_raytracing = False                   # default
e.shadow_pool_size = '128'                 # default is '512'
e.shadow_ray_count = 1                     # default
e.gi_irradiance_pool_size = '16'           # default, the smallest
e.use_overscan = True                      # keeps AO correct at picture edges
s.view_layers[0].eevee.ambient_occlusion_distance = 0.3
```

- If you see "Shadow buffer full", raise the shadow pool to `'256'`, or turn off shadows on the fill and rim lights ([manual](https://docs.blender.org/manual/en/latest/render/eevee/light_settings.html) [manual]).
- Run in the background: `blender --background --factory-startup --python room.py`. Test once that EEVEE renders this way on this PC.
- If Vulkan crashes or draws errors, start with `--gpu-backend opengl` ([command line](https://docs.blender.org/manual/en/latest/advanced/command_line/arguments.html) [manual]).
- Memory plan [mine]: Unity closed, one Blender process, at least 2.5 GB free before start, room below 150,000 triangles, no image texture above 1024 px, quit Blender after each room.
- If memory is still a problem: render at 1600×720 and enlarge, or render the picture in strips with `use_border` and `use_crop_to_border`. Strips can show small AO differences at the joins.
- Room renders do not need the compositor. Set `s.render.use_compositing = False`.

### 4.3 Camera and room size

One camera for all rooms [mine, calculated]:

- Perspective camera, 50 mm lens, 36 mm sensor, height 1.5 m, **no tilt**.
- Distance to the back wall: 9.26 m. The picture then covers 6.67 × 3.0 m at the wall.
- `shift_y = -0.075`. This moves the view down without tilting. Lens shift keeps parallel lines straight, and rotating the camera does not ([manual](https://docs.blender.org/manual/en/latest/render/cameras.html) [manual]).
- Result: the wall is visible from -0.5 m to 2.5 m, and about 2.3 m of floor depth is visible.
- Room: 6.0–6.4 m wide. Give walls real thickness (0.1 m or more). Thin walls can leak light ([limitations](https://docs.blender.org/manual/en/latest/render/eevee/limitations/limitations.html) [manual]).

**Picture zones (2400×1080):**
- Middle 1920 px: always visible on a 16:9 phone.
- Middle 1600 px: all clues and doors go here.
- Outer 240 px on each side: only wall, curtain or shelf. Seen on 20:9 phones.
- 4:3 tablets: show the picture inside a paper frame.

### 4.4 Main material: "Storybook surface"

Sources for the parts: a colour ramp after a diffuse BSDF makes a toon shader ([manual](https://docs.blender.org/manual/en/latest/render/shader_nodes/color/shader_to_rgb.html) [manual]). A Map Range between the two controls the cut-off ([toon tutorial](https://github.com/TehMerow/Tutorials/wiki/Toon-Shading-with-Eevee) [page]). Linear ramps give a soft toon look for walls ([Spiral Atlas](https://spiralatlas.github.io/more-on-toon-shading) [page]). **The full recipe and its numbers are mine. It is not tested.**

```
Diffuse BSDF (white) -> Shader to RGB -> RGB to BW -> Map Range (0.05..0.85 -> 0..1)
   = L (light amount)

Ambient Occlusion node (distance 0.3) -> Map Range (0.4..1.0 -> 0..1) = A
Noise Texture (object coords, scale 1.5, detail 2) -> Map Range (-> -0.06..+0.06) = N

F = clamp(L * A + N)

Color Ramp on F, three palette colours:
   0.00-0.30  Shadow colour
   0.42-0.62  Base colour
   0.85-1.00  Light colour
   furniture: narrow, clear steps (about 0.06 wide)
   walls and floor: wide, soft steps (0.2 or more)

-> multiply by a vertical gradient (bottom 0.92, top 1.06)
-> Emission (strength 1.0) -> Material Output
```

- Why emission: the ramp already holds the final colour. Real light must not change it again.
- Light **colour** is lost in this recipe, because only brightness is used. Bring back the warm lamp and cool rim with a second Shader to RGB branch: take its colour, multiply by about 0.15–0.25, and add it at the end.
- Noise added before the ramp makes the light edge uneven, like a brush edge.
- **Limits** [manual]: Shader to RGB works like a "Blended" material. Its result in render passes is not reliable. Many samples may be needed for clean soft shadows. The **Toon BSDF, "Only Local" AO, Pointiness and Random per Island do not work in EEVEE** ([list](https://docs.blender.org/manual/en/latest/render/eevee/limitations/nodes_support.html) [manual]).
- Make it **one node group** with palette inputs. All rooms use it. Changing the case palette then takes seconds.
- Free pack models: delete their materials and use this group.

**Patterns, all procedural:**
- Wallpaper stripes: object X coordinate -> sine -> narrow ramp -> mix two wall tones.
- Wallpaper motif: small flat mesh shapes repeated 1 mm in front of the wall. Easier to control than texture maths.
- Floor boards: real thin boxes with small gaps. Each board gets a slightly different colour through an object property.
- Wood grain: Wave Texture with distortion, stretched 8:1, 5% contrast only.

### 4.5 Outlines

| Method | Result | Memory | Decision |
|---|---|---|---|
| **Inverted hull** (Solidify modifier with flipped normals) | Outside lines only. Geometry about doubles. Can cut into other surfaces ([comparison](https://github.com/TehMerow/Tutorials/wiki/Line-Art-with-Blender) [page]) | Low with low-poly models | **Use this** |
| Grease Pencil Line Art | Also inside lines, contours and marked edges [same page]. Each Line Art modifier repeats the full calculation ([manual](https://docs.blender.org/manual/en/latest/grease_pencil/modifiers/generate/line_art.html) [manual]) | Medium | Second choice. One modifier only |
| Freestyle | Good lines | The manual says "highly memory demanding". It loads all meshes at once and finds no lines where faces cross ([manual](https://docs.blender.org/manual/en/latest/render/freestyle/introduction.html) [manual]) | Avoid on this PC |

**Inverted hull recipe.** Settings exist in the [Solidify](https://docs.blender.org/manual/en/latest/modeling/modifiers/generate/solidify.html) and [material](https://docs.blender.org/manual/en/latest/render/eevee/material_settings.html) pages [manual]. The values are [mine].

1. Material slot 0 = storybook surface. Slot 1 = "ink": Emission, plum, `use_backface_culling = True`.
2. Modifier order: Bevel, then Solidify (last).
3. Solidify: `use_flip_normals = True`, `material_offset = 1`, `use_rim = False`, `offset = 1`.
4. Thickness for a line of `px` pixels: `thickness = px * D * 36 / (50 * 2400)`. `D` is the distance from the camera in metres. Example: 5 px at 8 m = 0.012 m.
5. Apply scale first. Normals must point outward and vertices must be merged, or the line breaks at corners.
6. Do not put a hull on walls, floor, flat decals or glass.
7. For a hand-made feel, change the thickness by ±25% with a vertex group and noise.

### 4.6 Layer and sprite export plan

**Best method for things that change: picture patches [mine].** Do not cut each drawer out as a see-through layer. Instead:

1. Render the full room in its start state: `room_base.png`.
2. Change one thing (drawer open, key taken, lamp on). Render the full room again.
3. A small Python script compares both pictures. It finds the changed rectangle, adds 8 px, and saves only that part.
4. Unity places the patch at the saved position when the state changes.

Shadows, outlines and overlaps are then always correct, and there are no bad edges. **Rule:** two things that change separately must not overlap or throw shadows on each other. If they do, render each combination.

| File | How | Use in Unity |
|---|---|---|
| `room_base` | Full render, no glow, 2400×1080, opaque | Background |
| `patch_<object>_<state>` | Difference method | State change |
| `mask_<object>` | Object white emission, everything else black, same camera | Highlight shape and tap shape. Tint it for the hint glow |
| `glow_<lamp>` | Glow light only, on black, blurred, half size | Additive sprite. Can flicker |
| `uv_<room>` | Only the UV clues in violet, everything else black | Additive. Shown only inside the UV light circle |
| `front_<object>` | Front object alone, transparent background | Moves a little for depth |
| `ghost_*`, `char_*` | Transparent background | Sprites above the room |
| `closeup_<object>` | Own camera and own detail | Puzzle views |

- Transparent background: `scene.render.film_transparent = True` ([manual](https://docs.blender.org/manual/en/latest/render/eevee/render_settings/film.html) [manual]), PNG, RGBA.
- Do not use holdout collections for final colour layers. EEVEE draws them without screen-space effects ([limitations](https://docs.blender.org/manual/en/latest/render/eevee/limitations/limitations.html) [manual]).
- The Indirect Only collection switch is marked "Cycles" in the [manual](https://docs.blender.org/manual/en/latest/editors/outliner/interface.html) [manual]. Do not plan on it.

**Item sprites (inventory):**
- One file, `item_studio.blend`. One camera, one light plan (same directions as the rooms), one scale rule.
- Camera: orthographic, 20° down, 25° to the side. The object fills 80% of a 512×512 picture.
- Outline: 8 px at 512, because the icon is shown small.
- No floor shadow in the file. Unity adds one soft shadow for all.
- Check each item at 96×96 px. It must be recognisable in 1 second.

**Phone memory:** one 2400×1080 picture is about 10.4 MB without compression. It is about 1.2 MB with ASTC 6×6 (my arithmetic). Unity's guide suggests 5×5 or 6×6 as a start and no mipmaps for sprites ([Unity Learn](https://learn.unity.com/tutorial/texture-size-color-space-and-compression-6266) [search]). Check outlines and gradients for damage. Use 4×4 if needed. Set Max Size to 4096, because 2400 is above 2048.

---

## 5. Characters and ghosts

### Honest options

| Option | Cost to script | Risk of looking cheap | Shipped games |
|---|---|---|---|
| Full 3D people with faces, close to camera | High | **Very high** | None found that prove it at our level |
| Small people in the room, almost no face | Low | Low | [Kentucky Route Zero](https://store.steampowered.com/app/231200/) [saw]: in its gas station picture the people and truck are tiny in a large, well-lit set |
| Person from behind, or behind glass | Low | Low | [Agent A](https://store.steampowered.com/app/801480/) [saw]: one picture shows a man in a hat from behind, another shows a woman far away behind a glass door |
| Small portrait next to text | Medium | Medium | [The Darkside Detective](https://play.google.com/store/apps/details?id=com.spookydoorway.darkside.android&hl=en&gl=US) [saw]: a tiny pixel portrait beside the text box |
| Flat cut-out figure in a 3D room | Medium | Medium | [Duck Detective](https://play.google.com/store/apps/details?id=com.happybroccoligames.duckdetective2&hl=en&gl=US) [saw]: 2D characters with a light outline in 3D scenes. A real artist drew these |
| No people in the rooms | None | Low | Tiny Room Stories, Cube Escape: I saw none in the rooms in the store pictures I viewed. I did not play them |
| Ghost as a see-through light shape | Low | **Lowest** | Ghost Case key art [saw]: a pale ghost in a mirror with hair over the face. Darkside [saw]: the ghost is a green-tinted figure |

**A warning about faceless people.** A review of Sable called the hidden faces "emotionally distant" while also finding weight in the characters ([review](https://cogconnected.com/review/sable-review/) [search]). Our story needs feeling. So the ghosts get simple faces, and the text, music and objects carry the rest.

### Recommendation: "rooms and ghosts first, people second"

**The detective (adult, about 25–35)**
- We play through their eyes. They are not walking around the room.
- They appear in three ways:
  1. a small portrait beside their text, 220–260 px high;
  2. from behind or from the side in a few story pictures;
  3. as a shape: hat or hair, long coat, bag with tools.
- Portrait design: head and shoulders, 3/4 view. Strong hair shape, round glasses, high scarf or collar. The scarf hides the mouth and neck, which are the hardest parts.
- Face: two dark oval eyes, two thick eyebrows, a simple nose wedge. No teeth, no wrinkles, no detailed lips.
- **Three expressions only:** neutral, surprised, worried. Change only eyebrows, eyelids and head angle.
- Do not use a brown hat, stubble and a blue coat. That is Ghost Case's detective.

**Living people (suspects, clients)**
- Show them through photos, painted portraits, letters, phone calls, shadows behind a door, hands, or a figure at a window.
- At most one living person on screen per case, small and still.

**Ghosts (the stars)**
- Low-poly figure with a smooth surface. The lower body fades into mist, so there are no legs to animate.
- One clear shape idea for each ghost: a baker's hat, a theatre dress, a diver's helmet. The shape is also a clue.
- Face: two soft glowing eyes and eyebrows. A small mouth only if needed. Three poses: lost, upset, at peace.
- Never bigger than about 45% of the picture height.
- The ghost starts as mint light with little detail. It gets clearer and warmer as the case is solved. This helps the story and also hides weak detail.

**Ghost material** (parts from a [hologram guide](https://blenderbasecamp.com/creating-a-hologram-material-in-the-eevee-render-engine/) [page]: mix Transparent and Emission, controlled by Layer Weight "Facing"). Values are [mine], not tested:
- Edge: `#A8FFE6`, about 90% visible. Centre: `#4FD6C2`, about 35% visible.
- Fade to 0% over the lowest third with an object Z gradient.
- If back faces make a mess, render the ghost as a solid picture plus a separate edge mask, and let Unity set the transparency. **This is the safer way.**
- Movement in Unity: slow up and down (6–10 px, 3 seconds), small wave in the lower part, soft glow sprite behind.

### What the game design must avoid
- Close-up talking faces. Lip movement. Voice scenes with faces.
- Walking characters. Long body animation.
- Hands holding things in detail. Show the object only.
- Groups of people. Crying or laughing close-ups. Kissing, fighting, eating.
- Puzzles that need reading small face expressions.
- A story where the suspect's face is the main clue. Use objects, clothes, handwriting and photos.

---

## 6. Free asset list

Nothing was downloaded. **Check the licence file inside each zip again on the download day** and record name, link, date and licence in `assets/README.md`.

### Clearly CC0

| Pack | Content | Format | Size | Fit for our style [mine] |
|---|---|---|---|---|
| [Quaternius Ultimate House Interior](https://quaternius.com/packs/ultimatehomeinterior.html) [saw] | 123 models: sofas, beds, shelves, doors, windows, curtains, fireplace, bath, kitchen, plants | FBX, OBJ, Blend | not shown | **Best first choice.** Normal proportions, no textures |
| [Quaternius Furniture Pack](https://quaternius.com/packs/furniture.html) [page] | 23 models: beds, chairs, tables | FBX, OBJ, Blend | not shown | Good |
| [Quaternius Ultimate Furniture](https://quaternius.com/packs/ultimatefurniture.html) [page] | 20 models | FBX, OBJ, Blend | not shown | Good |
| [Quaternius Ultimate Food](https://quaternius.com/packs/ultimatefood.html) [page] | 103 models | FBX, OBJ, Blend | not shown | Kitchen, bakery |
| [Quaternius Fantasy Props MegaKit](https://quaternius.com/packs/fantasypropsmegakit.html) [page] | 211 models in the full kit. **Only a part is free** | FBX, OBJ, glTF | not shown | Old chests, bottles, attic |
| [Quaternius Universal Base Characters](https://quaternius.com/packs/universalbasecharacters.html) [page] | 6 bodies (also teen), 20 hairstyles. Only a part is free. About 13,000 triangles each | FBX, glTF | 122 MB for the free version ([itch.io](https://quaternius.itch.io/universal-base-characters) [search]) | Body and hair base for the detective and ghosts |
| [Quaternius Modular Men](https://quaternius.com/packs/ultimatemodularcharacters.html) and [Modular Women](https://quaternius.com/packs/ultimatemodularwomen.html) [page] | 11 and 10 characters, with 24 animations | FBX, OBJ, Blend | not shown | Clothes and pose base |
| [KayKit Furniture Bits](https://kaylousberg.itch.io/furniture-bits) [saw] | 50+ models | OBJ, FBX, glTF | 3.6 MB | Rounded and **toy-like**. Filler only |
| [KayKit Halloween Bits](https://kaylousberg.itch.io/halloween-bits) [page] | 60+ models: cemetery and spooky items | OBJ, FBX, glTF | 5.3 MB | Outdoor scenes. Toy-like |
| [KayKit Restaurant Bits](https://kaylousberg.itch.io/restaurant-bits) [page] | 140+ models: food and kitchen | OBJ, FBX, glTF | 10 MB | Kitchen filler |
| [KayKit RPG Tools Bits](https://kaylousberg.itch.io/rpg-tools-bits) [page] | 45+ tools: lantern, hammer, scissors | OBJ, FBX, glTF | 3.7 MB | Workshop, item base |
| [Kenney Furniture Kit](https://kenney.nl/assets/furniture-kit) [search] | 140 files | not checked | not checked | Very simple. Filler |
| [Poly Haven](https://polyhaven.com/license) [page] | Models, textures, sky images, all CC0 | several | different for each | Realistic and heavy. Use only as a shape guide, or reduce it strongly |

KayKit pages also ask people not to resell unchanged copies. We do not do that.

### Not clearly CC0: be careful

| Pack | Problem |
|---|---|
| [Zsky Ultimate Interior Props](https://zsky2000.itch.io/ultimate-interior-props) [page] | **CC BY 4.0**, not CC0. 100+ models, 125 MB. Allowed only with a credit to Zsky in the game |
| [OpenGameArt "LowPoly House Interior Pack"](https://opengameart.org/node/126986) [search] | The page did not open. It looks like the Quaternius pack. Use the Quaternius page |
| Kenney packs other than Furniture Kit | I could not open the pages. Check the licence for each pack |
| Any Sketchfab, BlenderKit or CGTrader model | Licence changes per model. Do not use without a written check |

**Rule [mine]:** at most 50% of the objects in one room may come from packs. Focus objects, clues and ghost tools are always our own.

---

## 7. Screen shape

**Decision: landscape.**

| Game | Store pictures | Source |
|---|---|---|
| Ghost Case | all landscape | [Play](https://play.google.com/store/apps/details?id=air.com.darkdome.the.ghost.mistery&hl=en&gl=US) [saw] |
| Haunted Laia | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=air.com.darkdome.haunted.laia&hl=en&gl=US) [saw] |
| Cube Escape Collection | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=air.com.RustyLake.CubeEscapeCollection&hl=en&gl=US) [saw] |
| Adventure Escape Mysteries | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=com.haiku.adventure.escape.game.mystery.stories&hl=en&gl=US) [saw] |
| Tiny Room Stories | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=com.kiarygames.tinyroom&hl=en&gl=US) [saw] |
| Duck Detective 2 | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=com.happybroccoligames.duckdetective2&hl=en&gl=US) [saw] |
| Echoes | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=com.gamma.echoes&hl=en&gl=US) [saw] |
| The Darkside Detective | 7 of 8 are 16:9, one is 4:3 | [Play](https://play.google.com/store/apps/details?id=com.spookydoorway.darkside.android&hl=en&gl=US) [saw] |
| Murder in Alps | the 8 checked are landscape | [Play](https://play.google.com/store/apps/details?id=com.nordcurrent.murderinalps&hl=en&gl=US) [saw] |
| An Elmwood Trail (chat game) | mixed: 4 wide, 4 tall | [Play](https://play.google.com/store/apps/details?id=com.techyonic.textbasedrpg&hl=en&gl=US) [page] |
| Monument Valley (tall buildings) | portrait | [Play](https://play.google.com/store/apps/details?id=com.ustwo.monumentvalley&hl=en&gl=US) [page] |

I measured the shape of the store pictures. This strongly suggests, but does not fully prove, how each game is held.

**Why landscape suits us [mine]:** a room wall is wider than it is high. Long 20:9 phones have extra space at the sides, and the inventory fits there without covering the floor. Agent A has its items in a column on the right side [saw].

**The cost:** one-hand play is harder. Keep all buttons near the thumbs, at the left and right edges.

---

## 8. UI style

**Name: "Case file and brass".** Warm paper, plum ink lines, chunky brass buttons.

**Why code can make it well [mine]:** it needs only rounded rectangles, thick lines, two-step shading, simple icons and paper shapes. SVG does these cleanly. SVG is weak at painted textures and realistic faces, so we do not ask for them.

**Games to study**
- [Ghost Case](https://store.steampowered.com/app/4883150/) [saw]: cream inventory squares with small outlined item pictures. Few round buttons. Copy the clarity, not the shapes.
- [Duck Detective 2](https://play.google.com/store/apps/details?id=com.happybroccoligames.duckdetective2&hl=en&gl=US) [saw]: cream speech bubbles, dark name label, coloured "next" button, large magnifying glass.
- [Agent A](https://store.steampowered.com/app/801480/) [saw]: items float at the right edge with no heavy bar.
- See also `R3_game_teardowns.md`, section 5.

**Rules (values are mine, for 1080 px height)**
1. Same plum line as the rooms: 5–6 px outside, 3 px inside.
2. **Buttons are objects.** Four parts: plum outline, brass face `#E3A93B`, lighter top strip `#FFC76B`, darker bottom lip `#A8692F`, 10–12 px high. When pressed, the face moves down 8 px and the lip disappears.
3. Main buttons are at least 150×150 px, with 25 px or more between them.
4. Panels are paper: cream `#F6E7C8`, corners not all equal, edges not perfectly straight, one tape, pin or paper clip, soft violet shadow. No plain white rectangles. No thin grey lines. No app-style lists.
5. Text is plum on cream. I calculated the contrast as 12.3:1, which is very good. Body text at least 40 px high.
6. At most two fonts: one with character for titles, one very clear font for text. Use fonts with the SIL Open Font License and record it. I did not choose fonts yet.
7. Icons: one shape, two tones, same light from top left, readable at 64 px. Draw them on one grid (128 px).
8. The **journal** is an open book on a desk. The **map** is a folded paper map with small house drawings and red string. The **tools** (EMF, UV light, radio) are Blender item renders, not flat icons, because the player "holds" them.
9. Buttons sit on the side areas of the picture. Nothing covers the middle 1600 px during play.
10. Every tap has an answer: button press, small bounce, sound.

**Export:** draw SVG by code, export PNG at 2× size, use 9-slice for panels and buttons. The free tool for SVG to PNG is not chosen or tested yet.

---

## 9. Plan for the first test room

**Room:** the detective's office at early evening (tutorial). It is cozy, has simple furniture, and can be reused in every case. **Focus object:** a locked wooden box on the desk, under a warm lamp.

**Before starting:** Unity closed. The other Blender session is not running. At least 2.5 GB of memory free. Write down the free memory.

| Step | Build | Check before going on |
|---|---|---|
| 1 | Grey boxes only: camera, wall, floor, desk, chair, bookshelf, window, door, rug, coat stand. 1200×540 px | Focal point is clear in grey. All big shapes are recognisable. No large empty hole |
| 2 | Lights only, white material | Clear light side and dark side. One light shape on the wall. Nothing lost in the dark |
| 3 | Storybook material, palette, AO, gradients. Flat colours, no patterns | Grey test (rule 9). Brightness test (rule 10) |
| 4 | Bevels, uneven shapes, second-level detail | No plain boxes left |
| 5 | Outline, 3 versions: full, thin, none | Choose at phone size |
| 6 | Wallpaper, floor boards, rug pattern, books, papers | Still calm. Focal point still wins |
| 7 | 8 tappable things: key, letter, photo, locked box, drawer, lamp, radio, picture frame | Sizes from rule 20 |
| 8 | Patches: drawer open, lamp off, key taken. Masks. One UV layer | Patches fit with no visible edge |
| 9 | One ghost: 3 poses. One detective portrait: 3 expressions | Section 5 rules |
| 10 | Final render 2400×1080, 64 samples | Write down render time and highest memory use |
| 11 | Put it together as one still picture with 4 UI buttons, the inventory and one text box | This is the picture we judge |

Limit: 3 rounds of correction. If it still fails, use the fallback in section 2.

### Pass or fail

**Measured by script**
- [ ] Average L* is 55–70. For this evening room, at least 50.
- [ ] Less than 5% of the pixels are darker than L* 15, not counting outlines.
- [ ] Each tappable thing is at least 100 px visible, with a 150×150 px tap area.
- [ ] Each tappable thing differs from its background by at least 20 L*.
- [ ] Highest memory use leaves the PC working. No crash in 3 renders.
- [ ] Changing the palette and rendering again needs no manual work.

**Judged by a reviewer who did not make it, at phone size (picture about 14 cm wide)**
- [ ] After 3 seconds, the reviewer names the correct focal point.
- [ ] The reviewer finds at least 7 of 8 tappable things in 60 seconds, without help.
- [ ] Nothing looks like a default grey 3D model, plastic, or a toy for small children.
- [ ] Placed next to the store pictures of Ghost Case, Agent A and Tiny Room Stories, it does not look like the cheapest one.
- [ ] The ghost and the portrait look like they belong in the same room.

**Final judge:** the owner, on a real phone. If possible, ask 5 or more people aged 13+: "Is this a real game? Who is it for?" At least 4 of 5 should say it is a real game and not for small children.

**All measured checks must pass, and at least 4 of the 5 judged checks.** "Does not look like the cheapest one" must always pass.

---

## 10. What could not be verified

- **Everything about our own render quality.** No render was made. The shader recipe, light strengths, bevel sizes, line sizes and object counts are my starting numbers.
- **Memory and render time on this PC.** I found no source for EEVEE on an 8 GB PC with Intel UHD 620. The official requirements page did not open. A third-party page says 8 GB is the minimum and 32 GB is recommended ([page](https://superrendersfarm.com/article/blender-system-requirements) [search]).
- **Vulkan on Intel UHD 620 in Blender 5.3.** Not checked. OpenGL is the backup.
- **EEVEE in background mode on Windows.** Not confirmed in the manual copy. Test it first.
- **The Blender websites** (docs, developer and studio) block automatic reading. I used the bundled manual and the raw release-note files. The bundled manual seems older than 5.3.
- **Whether AO and Shader to RGB in 5.3 behave as I expect.** The AO code changed in 5.2.
- **The new 5.3 lighting nodes:** no written node setup found. Their Python names are not known to me.
- **How the rival games made their art:** Ghost Case, Haunted Laia and Tiny Room Stories methods are unknown. Only Agent A has a developer article that I read.
- **Real orientation of the games:** taken from store pictures, not from playing.
- **Kentucky Route Zero characters:** I saw one store picture. I found no source about how the characters are made.
- **Old Man's Journey and Lumino City:** I saw only small preview pictures.
- **Kenney pages** did not open. Quaternius download sizes are not shown on its pages.
- **Whether code-made art must be declared as AI-made** for store pictures. Read the Play Console text before release.
- **Fonts and the SVG to PNG tool:** not researched.
