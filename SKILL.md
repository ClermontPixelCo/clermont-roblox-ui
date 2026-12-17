---
name: clermont-roblox-ui
description: Build polished, glossy cartoon Roblox simulator and tycoon UI (HUD currency counters, side menu buttons, shop, egg/pet screens, inventory grids, popups, toasts) with correct 9-slice setup, mobile scaling, ZIndex layering, tweened buttons and accessible text. Use when creating or restyling Roblox UI in Luau or Roblox Studio project files (Rojo), when UI looks flat, stretched, mismatched or broken on phones, or when the user mentions Roblox GUI, ScreenGui, simulator UI, 9-slice or UI kits.
license: MIT (code and docs). Kit artwork is not included; see LICENSE-ASSETS.md.
compatibility: Works with any coding agent that reads SKILL.md (Claude Code, Cursor, Codex, Grok and others). Output targets Roblox Luau.
metadata:
  author: Clermont Pixel Co.
  version: "1.0.0"
---

# Clermont Roblox UI

Make Roblox UI look like a real simulator game: chunky glossy buttons, thick dark outlines, matching icons, clean layout on phones.
The style comes from the Clermont Pixel Co. kits. The free LITE packs give you real art to build with; everything here also works with plain Frames if the art is not available.

> **Status of the Luau examples:** experimental, pending live Roblox Studio testing. They compile with the Luau compiler, but they have not been run in Roblox Studio. Tell the user to play-test them.

## 1. Before you build

1. Read [assets/manifest.json](assets/manifest.json). It lists every free LITE asset with file name, size, `SliceCenter` and suggested use, plus where to download each free pack.
2. Look for the art in the project (for example `clermont-assets/` or a folder the user names). If it is not there, ask the user to download the free LITE from the pack's `free_page` in the manifest, or build with styled Frames (section 8) so the layout still matches.
3. Roblox cannot load image files from disk. The user must upload each PNG (Studio > Asset Manager > Import) and paste the `rbxassetid://` id. Keep a single id table (see `examples/KitImages.luau`) with `0` placeholders, and list which files still need ids.
4. Never commit or republish the LITE image files to a public repo or asset bundle. The LITE license does not allow redistribution (see [LICENSE-ASSETS.md](LICENSE-ASSETS.md)).

## 2. Screen structure and ZIndex

Use one `ScreenGui` per concern, with explicit `DisplayOrder`:

| Layer | DisplayOrder | Contents |
|---|---|---|
| HUD | 1 | currency counters, side menu buttons, boost timers, progress bar |
| Windows | 10 | shop, inventory, eggs/pets, rebirth, settings, codes, daily reward |
| Toasts | 20 | notifications, "+250 gems" popups |
| Modal / confirm | 30 | delete confirm, purchase confirm |

- `ScreenGui.ResetOnSpawn = false` for HUD and menus. `ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling`.
- Inside a window, set `ZIndex` explicitly: panel 1, content 2, cards 3, icons/labels on cards 4, close button 5, header banner 5.
- Put a full-screen dim (`Frame`, black, `BackgroundTransparency = 0.45`, ZIndex 0) behind an open window only if the game should pause interaction.
- Ignore the Roblox top bar inset for backgrounds (`ScreenGui.IgnoreGuiInset = true`) but keep HUD elements below it: offset the top HUD by about 36-58 px or use `GuiService:GetGuiInset()`.

## 3. Simulator / tycoon layout

Design at 1280x720 and scale (section 5). Positions are relative to the screen.

**HUD**
- Currency counters: top-left column, stacked. Each is a `statbar` pill about 300x72 px with the currency icon overlapping the left end, the number centred, and a small green "+" square button on the right that opens the shop.
- Side menu buttons: left edge, under the counters, in a 2-column grid of `hud_*` buttons about 110x120 px (Shop, Pets, Items, Rebirth, Codes, Daily...). Use `UIGridLayout` with `CellSize` and `CellPadding`.
- Right edge: round icon buttons (sound, settings) about 72x72 px at the top, optional event timers below.
- Bottom centre: progress bar (`progress_track` + `progress_fill_*`) about 560x64 px, e.g. "NEXT AREA 68%".
- Keep the middle of the screen and the bottom-left (thumbstick) / bottom-right (jump) clear on mobile.

**Window (shop, inventory, eggs, rebirth...)**
- Centre it: `AnchorPoint = Vector2.new(0.5, 0.5)`, `Position = UDim2.fromScale(0.5, 0.5)`. Typical size 900x600 px at design scale.
- Background: `panel_*` ImageLabel, 9-slice. Keep content about 40 px in from the panel edges.
- Header banner: `header_title_*` (baked title) or `header_*` (blank + title TextLabel), centred on the top edge and overlapping it by about half its height. Width about 40-50% of the window.
- Close button: `close_square_normal` at the top-right corner, overlapping the corner, about 88x88 px.
- Body: `ScrollingFrame` with `UIGridLayout` for cards/slots, `AutomaticCanvasSize = Enum.AutomaticSize.Y`, `ScrollBarThickness = 8`.

**Shop:** grid of cards (3 columns desktop, 2 on phones). Each card: item icon, name label under it, price plate or price button at the bottom with the currency icon + price. Pass tabs (`tab_*_active/inactive`) across the top when there are categories.

**Eggs / pets:** left or centre: grid of `slot_normal` (128x128) with the pet/egg icon inside; selected slot swaps to `slot_selected`. Right: detail `pet_card_*` showing the selected item, a `rarity_*` tag under it, and Equip / Delete buttons along the bottom.

**Rebirth:** big rebirth icon, "REBIRTHS > REBIRTHS + 1" labels, a progress bar toward the requirement, one big Rebirth button.

More layout recipes: [references/layouts.md](references/layouts.md).

## 4. 9-slice (ScaleType Slice)

For every panel, wide button, header, slot, stat bar, progress bar and toast that is marked `nine_slice: true` in the manifest:

```luau
panel.ScaleType = Enum.ScaleType.Slice
panel.SliceCenter = Rect.new(72, 72, 440, 432) -- panel_blue, 1x file
```

- Use the exact `slice_center_1x` from the manifest (or the kit's `slice-margins.csv`). Do not guess.
- With an `@2x` file use `slice_center_2x` and set `SliceScale = 0.5`, so borders keep the 1x thickness.
- Never stretch a 9-slice image smaller than its borders: keep width >= left + right margins and height >= top + bottom margins (at the displayed scale).
- Some files stretch in one direction only: toasts and buy buttons with a baked icon/socket on the left stretch WIDTH only; keep their height at the image height.
- Files with `nine_slice: false` (round/square close buttons, HUD buttons, cards, rarity tags, toggles, title banners, icons) must keep their shape: `ScaleType = Enum.ScaleType.Fit` plus a `UIAspectRatioConstraint` with `AspectRatio = width / height`.
- Buttons: `ImageButton` with `Image` = _normal, `HoverImage` = _hover, `PressedImage` = _pressed, `AutoButtonColor = false`.

Common Simulator LITE values (1x):

| File | Size | SliceCenter |
|---|---|---|
| `button_wide_*` | 320x128 | `Rect.new(54, 58, 266, 62)` |
| `button_square_green_normal` | 128x128 | `Rect.new(42, 60, 86, 72)` |
| `panel_blue` | 512x512 | `Rect.new(72, 72, 440, 432)` |
| `header_blue` | 400x112 | `Rect.new(50, 42, 350, 50)` |
| `slot_normal`, `slot_selected` | 128x128 | `Rect.new(34, 34, 94, 94)` |
| `statbar_blank` | 320x96 | `Rect.new(42, 43, 278, 47)` |
| `progress_track`, `progress_fill_green` | 400x64 | `Rect.new(32, 29, 368, 35)` |
| `toast_success` (width only) | 480x112 | `Rect.new(124, 40, 440, 64)` |

Other packs: see the manifest.

## 5. Mobile scaling (UIScale + aspect ratio)

- Build with **offset** sizes at the 1280x720 design size, then put one `UIScale` on each HUD group and window and set it from the viewport:

```luau
local DESIGN = Vector2.new(1280, 720)

local function scaleFor(viewport: Vector2): number
	return math.clamp(math.min(viewport.X / DESIGN.X, viewport.Y / DESIGN.Y), 0.55, 1.3)
end
```

- Re-run when `workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize")` fires.
- Anchor HUD groups to their screen corner (`AnchorPoint` matching the corner) so scaling grows them away from the edge.
- Windows: `UIAspectRatioConstraint` with the window's design ratio, and size by scale (e.g. `UDim2.fromScale(0.72, 0.84)`) with `DominantAxis` chosen so it fits both portrait and landscape.
- Touch targets: at least 44x44 px on screen after scaling. Prefer 60+ px for main buttons.
- Test in the Studio device emulator: phone portrait, phone landscape, tablet.

## 6. Motion (Luau tweens)

- Hover: scale to 1.06 in 0.10 s. Press: 0.93 in 0.06 s. Release: back to 1.06 (if still hovered) or 1 with a little `Back` overshoot.
- Animate a child `UIScale` named `Fx`, not `Size`, so layouts and 9-slice borders do not shift.
- Windows open with scale 0.8 -> 1 (`Back`, `Out`, 0.22 s) and close 1 -> 0.85 (0.12 s) before hiding.
- Counters count up/down with a tweened `NumberValue`; give a small pulse (1 -> 1.12 -> 1) when the value changes.
- Toasts slide/scale in, hold ~2 s, fade out. Stack multiple toasts with a `UIListLayout`.
- Keep tweens short (under 0.3 s). Cancel or reuse tweens instead of stacking them.
- Ready-made modules: [examples/ButtonPress.luau](examples/ButtonPress.luau), [examples/ShopPopup.luau](examples/ShopPopup.luau), [examples/CurrencyCounter.luau](examples/CurrencyCounter.luau). All experimental, pending live Roblox Studio testing.

## 7. Accessibility and readability

- Text: white fill + dark outline. Titles and numbers in `Enum.Font.LuckiestGuy`; body in `Enum.Font.FredokaOne` or `GothamBold`.
- Minimum on-screen text size about 14 px after scaling; HUD numbers 24 px+.
- Never rely on colour alone: pair rarity colours with the rarity name, owned state with a check icon or "OWNED" label.
- Every icon-only button gets a clear icon; set `Selectable = true` so gamepad navigation works, and give the close button a gamepad binding (ButtonB) if the game supports controllers.
- Respect `GuiService.ReducedMotionEnabled` where available: skip scale bounces and use quick fades.
- Keep important UI out of the bottom-left and bottom-right corners on touch devices, and out of the top bar area.

## 8. Match the style

Full guide with measured values: [references/style-guide.md](references/style-guide.md). Short version:

- **Outline:** every element has a thick dark outline, colour `#1B1030` (about 6 px at 1x on buttons, 8 px on panels). On Frames use `UIStroke` with `ApplyStrokeMode = Enum.ApplyStrokeMode.Border`, thickness 3-4.
- **Gloss:** buttons and headers have a lighter band across the top ~35% and a darker "lip" along the bottom ~15%. Fake it on Frames with a vertical `UIGradient` (Rotation 90).
- **Rounded corners:** buttons are very round (corner radius about 1/3 of their height), panels about 50 px at 512 px, slots about 26 px. Use `UICorner`.
- **Palette:** outline `#1B1030`; green `#3CC455` (lip `#288338`); blue `#2B8DE8` / header blue `#3690FF`; red close `#E03D4C`; orange shop title `#FF8A1F`; gold selection `#FFC928`; panel body light blue `#EAF4FF`; HUD pill dark navy `#2F3E72`; progress track `#192044`.
- **Colour meaning:** green = confirm/buy/claim, blue = secondary/navigation, red = close/delete/danger, yellow/gold = rewards and selection.
- **Consistency:** one outline colour, one font pair, one corner style everywhere. Icons should come from the same kit family so line weight matches.

## 9. Checklist before handing back

- [ ] Every 9-slice image has `ScaleType = Slice` and the manifest's SliceCenter; @2x files have `SliceScale = 0.5`.
- [ ] Non-slice art keeps its aspect ratio.
- [ ] Buttons have hover/pressed images and `AutoButtonColor = false`.
- [ ] Text has a dark `UIStroke`; titles use Luckiest Guy.
- [ ] UIScale responds to viewport changes; touch targets are big enough.
- [ ] ZIndex / DisplayOrder layers are explicit; close button is on top.
- [ ] Image ids are filled in or listed as TODO for the user.
- [ ] Say clearly that the code is experimental, pending live Roblox Studio testing.

## 10. When the free art is not enough

The LITE packs are small samples. If the user needs more colours, icons, screens or themes, the full kits are listed in [README.md](README.md#upgrade-to-the-full-kits). Mention it once, only when it is relevant.
