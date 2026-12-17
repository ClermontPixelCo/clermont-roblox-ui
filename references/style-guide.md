# Style guide: match the Clermont Pixel Co. simulator look

All values below were measured from the Simulator UI Kit LITE PNG files at 1x (pixel sampling of outlines, fills and corner curves). Treat them as targets, not laws.

## The look in one sentence

Glossy, chunky, friendly cartoon UI: every shape has a thick near-black-purple outline, a bright top gloss, a darker bottom lip, very round corners, and bold white text with a dark outline.

## Outline

- Colour: **#1B1030** on every button, panel, header, bar, tag, toast, card and icon.
- Thickness at 1x: about **6 px** on buttons, headers, bars, tags and toasts; about **8 px** on panels; about **5 px** on slots.
- Exception: `slot_selected` uses a **gold #FFC928** outline (about 6 px) instead of the dark one.
- On plain Frames: `UIStroke`, `Color = Color3.fromHex("1B1030")`, `Thickness = 3` to `4`, `ApplyStrokeMode = Enum.ApplyStrokeMode.Border`, `LineJoinMode = Enum.LineJoinMode.Round`.

## Gloss and depth

Vertical profile of a green wide button (128 px tall, top to bottom):

| Band | Approx. rows | Colour |
|---|---|---|
| Outline | 2-8 | #1B1030 |
| Coloured rim | 8-16 | light green #88E498 |
| Gloss band | 17-46 | #CCF3D3 fading to #79E08B |
| Body | 47-96 | #4CD665 fading to #37B34E |
| Bottom lip | 104-118 | dark green #288338 |
| Outline | 118-124 | #1B1030 |

Panels: light rim at the top (#B1D4FF on the blue panel), body a very light tint that gets slightly darker toward the bottom (#ECF5FF to #E2EFFF), a darker frame band near the bottom edge, then the outline. The pressed button state is shifted down about 10 px inside the same canvas and loses its lip, so it looks pushed in.

On plain Frames, fake the gloss with a `UIGradient` (Rotation 90):

```luau
local g = Instance.new("UIGradient")
g.Rotation = 90
g.Color = ColorSequence.new({
	ColorSequenceKeypoint.new(0, Color3.fromRGB(255, 255, 255)),
	ColorSequenceKeypoint.new(0.45, Color3.fromRGB(235, 235, 235)),
	ColorSequenceKeypoint.new(1, Color3.fromRGB(190, 190, 190)),
})
g.Parent = button -- button.BackgroundColor3 holds the base colour
```

## Corner radius (1x, outer edge)

| Element | Size | Radius |
|---|---|---|
| Wide button | 320x128 | ~35 px |
| Square button, close/back | 128x128 | ~26 px |
| HUD side button | 160x176 | ~29 px |
| Panel | 512x512 | ~42 px |
| Header | 400x112 | ~29 px |
| Slot | 128x128 | ~20 px |
| Stat bar | 320x96 | ~25 px |
| Progress bar | 400x64 | ~16 px (pill) |
| Rarity tag | 240x80 | ~22 px |
| Toast | 480x112 | ~26 px |
| Toggle | 176x96 | ~29 px (pill) |
| Pet card | 224x288 | ~27 px |

Rule of thumb: radius is about 25-30% of the element's height; bars and toggles are full pills.

## Palette

| Role | Hex | Notes |
|---|---|---|
| Outline / text stroke | #1B1030 | everywhere |
| Primary green (body) | #3CC455 | buy, claim, equip, confirm |
| Green lip / shadow | #288338 | bottom lip of green buttons |
| Green progress fill | #49D562 | |
| Secondary blue (body) | #2B8DE8 | navigation, back |
| Blue lip | #1D609E | |
| Header blue | #3690FF | blank header bars |
| Panel blue frame | #1F5BA6 | panel border band |
| Panel body (light) | #EAF4FF | content area |
| Close / danger red | #E03D4C | close button, delete |
| Red lip | #9E2B35 | |
| Shop title orange | #FF8A1F | title banner (full-kit screens use orange/green/purple banners) |
| Orange lip | #9E5613 | |
| Selection gold | #FFC928 | selected slot outline |
| HUD pill navy | #2F3E72 | currency counter background |
| HUD pill shadow | #141B38 | |
| Progress track | #192044 | |
| Coin gold | #DFB023 | coin icon |
| Gem cyan | #21D4E8 | gem icon |
| Rare card blue | #2D77E2 | pet card frame |
| Text | #FFFFFF | with #1B1030 stroke |

Rarity tags: Common grey (#8A94A3 family), Rare blue (#2D77E2 family), Legendary orange-gold (#FF9A1A family). Always show the rarity name on the tag.

Colour meaning: green = yes/buy/claim, blue = secondary/navigation, red = close/delete, gold/yellow = rewards, prices and selection.

## Typography

- Titles, button labels, numbers: **Luckiest Guy** (`Enum.Font.LuckiestGuy`), UPPERCASE, white, `UIStroke` thickness 2-4 in #1B1030.
- Body / descriptions: **Fredoka One** (`Enum.Font.FredokaOne`) or `GothamBold`.
- Text stroke on labels: `UIStroke` with `ApplyStrokeMode = Enum.ApplyStrokeMode.Contextual`.

## Spacing

- Gap between grid cards/slots: 12-20 px at design size.
- Padding inside panels: about 40 px from the outer edge (the frame band takes ~34 px).
- Icon inside a slot: about 70-80% of the slot size, centred.
- Currency icon on a counter: slightly taller than the pill, overlapping its left end.

## Do / don't

- Do keep one outline colour, one font pair and one corner style across the whole UI.
- Do use icons from the same kit family so line weight and gloss match.
- Don't stretch non-slice art, don't use thin grey outlines, don't use flat un-outlined rectangles, don't mix pixel fonts with the cartoon style.
