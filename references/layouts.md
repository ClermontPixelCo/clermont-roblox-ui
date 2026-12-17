# Layout recipes (design size 1280x720)

Sizes are offset pixels at design size; the responsive `UIScale` handles other screens.

## HUD currency column (top-left)
```
Holder: AnchorPoint (0,0), Position (0.015, 0) + top inset offset (~12 px below the Roblox top bar)
  UIListLayout: Vertical, Padding 10 px, SortOrder LayoutOrder
  CoinsCounter  ~300x72   statbar_coins or statbar_blank + coin icon
  GemsCounter   ~300x72   statbar_blank + gem icon
  RebirthsCount ~300x72   optional
```
Counter internals: icon ImageLabel ~84x84 anchored left centre and shifted -12 px; number TextLabel from x=80 to the "+" button; "+" ImageButton ~60x60 (button_square_green_normal) anchored right centre, opens the shop.

## Side menu (left)
```
Holder: AnchorPoint (0, 0.5), Position (0.015, 0.55)
  UIGridLayout: CellSize 110x120, CellPadding 12x12, FillDirectionMaxCells 2
  Buttons: hud_shop and friends (160x176 art, ScaleType Fit + UIAspectRatioConstraint 160/176)
```

## Bottom progress bar
```
Bar: AnchorPoint (0.5, 1), Position (0.5, 0.96), Size 560x64
  Track: progress_track (Slice)
  Fill: progress_fill_green (Slice), Size = UDim2.fromScale(progress, 1)
  Label: centred, Luckiest Guy, e.g. "NEXT AREA 68%"
```

## Window template
```
Window: AnchorPoint (0.5,0.5), Position (0.5,0.5), Size 900x600, BackgroundTransparency 1
  UIScale (responsive)
  UIAspectRatioConstraint 1.5
  Panel: panel_* fills the window (Slice), ZIndex 1
  Header: header_title_* ~420x100, AnchorPoint (0.5, 0.5), Position (0.5, 0), ZIndex 5
  Close: close_square_normal ~88x88, AnchorPoint (0.5, 0.5), Position (1, 0), ZIndex 5
  Body: Position ~(40, 60), Size = window minus 80 px horizontally and 100 px vertically, ZIndex 2
```

## Shop
- Body = ScrollingFrame + UIGridLayout, CellSize ~250x290, 3 columns (2 on narrow screens), CellPadding 18.
- Card: pet/shop card art or slot background; icon centred in the top 60%; name label under it; price button at the bottom (~190x70) with currency icon + price.

## Eggs / pets inventory
- Left ~62%: ScrollingFrame grid of slot_normal 128x128 (CellPadding 12). Selected slot -> slot_selected.
- Right ~34%: pet_card_* (~224x288) with the selected icon, name label at the bottom of the card, rarity tag (~180x60) below, multiplier text under the tag.
- Bottom of left area: Equip (green) and Delete (red) wide buttons ~230x84.

## Egg hatch screen
- Row of egg choices (egg icons on cards) with price buttons; centre: big selected egg; bottom: "HATCH" and "AUTO" buttons. Reveal: the hatched pet pops in (UIScale 0 -> 1.15 -> 1, Back Out) over the card.

## Rebirth
- Centred column: rebirth icon ~140x140, "REBIRTHS > REBIRTHS + 1", progress bar ~520x56 showing requirement progress, one Rebirth button ~300x100.

## Settings
- Rows ~720x84: label on the left, toggle_on/off (~132x72) on the right. Keep toggle aspect ratio 176:96.

## Toasts
- Top centre, AnchorPoint (0.5, 0), Position (0.5, 0.08). toast_success ~480x112, stretch width only. Stack with UIListLayout.
