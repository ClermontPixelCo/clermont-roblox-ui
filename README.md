# clermont-roblox-ui

A free skill that teaches AI coding agents (Claude Code, Cursor, Codex, Grok and others) to build polished Roblox simulator and tycoon UI: HUD currency counters, side menu buttons, shops, egg and pet screens, popups and toasts, in the glossy cartoon style of the Clermont Pixel Co. kits.

![Simulator UI kit in-game mockup](media/simulator-ui-in-game-mockup-1280.png)

Agents are good at Luau but often make UI that is flat, stretched, mismatched, or broken on phones. This skill gives them the layout rules, the exact 9-slice values, mobile scaling, tween patterns and the style measurements (outline colour and thickness, gloss, corner radius, palette) taken from the real kit art.

**Status:** the Luau examples are experimental, pending live Roblox Studio testing. All artwork is original and made procedurally by Clermont Pixel Co. (no AI art).

## What's inside

| Path | What it is |
|---|---|
| [`SKILL.md`](SKILL.md) | The skill, in the standard Agent Skills format (layout, 9-slice, mobile scaling, ZIndex, tweens, accessibility, style, checklist) |
| [`AGENTS.md`](AGENTS.md) | Pointer for agents that read AGENTS.md (Codex and others) |
| [`.cursor/rules/`](.cursor/rules/clermont-roblox-ui.mdc) | Cursor rule that points to the skill |
| [`references/style-guide.md`](references/style-guide.md) | "Match the style" guide with measured colours, outlines, gloss and corner radii |
| [`references/layouts.md`](references/layouts.md) | Layout recipes for HUD, windows, shop, eggs/pets, rebirth, settings, toasts |
| [`assets/manifest.json`](assets/manifest.json) | Every free LITE asset: file name, size, SliceCenter, suggested use, free download page |
| [`examples/`](examples/README.md) | Luau ModuleScripts: currency counter, shop popup, button press animation, responsive scale, number formatting, image id table |

![Six ready-made screens from the full Simulator UI Kit](media/simulator-ui-6-screens-1280.png)

## The free art

The skill works with the free LITE packs. They are **not bundled here**, because the LITE license does not allow redistributing the files in another bundle (see [LICENSE-ASSETS.md](LICENSE-ASSETS.md)). Download them for free:

- [Simulator UI Kit LITE](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-simulator-ui-kit-free/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) (38 pieces: buttons, panel, slots, stat bars, progress, toast, rarity tags, 10 icons)
- [Shop & Game Pass UI Kit LITE](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-shop-gamepass-ui-kit-free/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill)
- [Winter Event UI Kit LITE](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-winter-event-ui-kit-free/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill)
- [Fishing Simulator UI Kit LITE](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-fishing-simulator-ui-kit-free/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill)
- [Roblox Game Icons Pack LITE](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-game-icons-pack-free/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) (20 icons)

Unzip into a folder in your project, for example `clermont-assets/`. Roblox can't load PNGs from disk, so upload the images in Studio (Asset Manager > Import) and put the ids in `examples/KitImages.luau`.

## Install

One line, using the open-source [skills CLI](https://www.npmjs.com/package/skills) (needs Node.js; installs from GitHub, no Clermont server involved):

```bash
npx skills add ClermontPixelCo/clermont-roblox-ui
```

Or copy the repo into your agent's skills folder yourself:

```bash
git clone https://github.com/ClermontPixelCo/clermont-roblox-ui.git
```

| Agent | Where the skill goes |
|---|---|
| Claude Code | `.claude/skills/clermont-roblox-ui/SKILL.md` in your project, or `~/.claude/skills/clermont-roblox-ui/SKILL.md` for all projects |
| Cursor | `.cursor/skills/clermont-roblox-ui/SKILL.md`, and/or copy `.cursor/rules/clermont-roblox-ui.mdc` into your project's `.cursor/rules/` |
| Codex | `.agents/skills/clermont-roblox-ui/SKILL.md`, or keep `AGENTS.md` in the project root and point it at this repo |
| Grok and other agents | Any skills folder the agent reads; otherwise tell it to read `SKILL.md` from the cloned folder |

The folder that holds `SKILL.md` must be named `clermont-roblox-ui`.

`ClermontPixelCo` is a placeholder until the repository is published.

## Share it with your agent

Paste this into your agent:

```
Install the clermont-roblox-ui skill from https://github.com/ClermontPixelCo/clermont-roblox-ui and use it to build my Roblox UI.
```

## Upgrade to the full kits

The LITE packs are small samples. The full kits add more colours, button states, icons, ready-made screens and themes, all in the same style and with the same SliceCenter format:

| Kit | What's in it |
|---|---|
| [Simulator UI Kit](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-simulator-ui-kit/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) | 168 UI pieces, 70 icons, 6 screens (Shop, Inventory, Settings, Rebirth, Codes, Daily Reward), native .rbxm starter (v3.2, live-tested in Roblox Studio across 5 themes) |
| [Shop & Game Pass UI Kit](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-shop-gamepass-ui-kit/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) | 127 shop UI pieces, 45 pass/product icons, 64 UI icons, 4 shop screens + HUD |
| [Winter Event UI Kit](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-winter-event-ui-kit/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) | 124 UI pieces, 40 icons, 4 event screens + HUD |
| [Fishing Simulator UI Kit](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-fishing-simulator-ui-kit/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) | 177 UI pieces, 86 icons, 6 screens |
| [Roblox Game Icons Pack](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/roblox-game-icons-pack/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill) | 150 icons in 9 categories |

All kits: [clermont-sheets.pages.dev/pixel/roblox-ui-kits/](https://clermont-sheets.pages.dev/pixel/roblox-ui-kits/?utm_source=github&utm_medium=referral&utm_campaign=agent-skill)

## License

- Code and documentation: [MIT](LICENSE).
- Kit artwork: not included; the LITE license in each download applies. See [LICENSE-ASSETS.md](LICENSE-ASSETS.md).

Not affiliated with, endorsed by or sponsored by Roblox Corporation.
