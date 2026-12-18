# Neon Arcade

A dark-neon layout for Herdr 0.1.21: deep violet surfaces with pink, cyan, mint and yellow accents, OpenMono Nerd everywhere, and 24 handmade 8×8 pixel-art sprites that sit where the space list's status dots used to be — animated in the sidebar and folded rail, with a 6×4 Sprite picker on right-click.

![Neon Arcade](preview.png)

![All 24 sprites animating](assets/sprites.webp)

## What you see

**Theme (`themes/neon.json`).** Canvas `#0b0718`; chrome `#150e2b`; terminal background `#100a20`; surface `#1b1236`; popover `#1f1540`; raised `#271a4c`; hover `#2a1d52`; selected `#33246a`; borders `#2e2159`; foreground `#ece7ff`; muted `#b3a8dd`; dim `#8076ab`; accent `#ff5cc8` with foreground `#1c0b2c`; ring `#4bf0e6`; status colors working `#4bf0e6`, blocked `#ff6188`, done `#5df2a0`, idle `#9d92c7`, unknown `#8076ab`. Terminal ANSI: normal `#2a2246 #ff5c8a #5df2a0 #ffd866 #61b8ff #d57bff #4bf0e6 #d9d2f7`, bright `#6d6396 #ff88ab #8affc0 #ffe89a #8fd0ff #e6a8ff #8cf7f0 #f7f4ff`.

**Window (`layouts/neon-arcade.json`, `"theme": "neon"`, `"font"` and `"ui_font": "OpenMono Nerd"`).** Clone of `main` v0.1.21 with `titlebar: "none"`, `background: "chrome"`, `traffic_lights: [12, 16]`, `terminal_padding: [6, 18]`, default sidebar width 268 px (the sidebar folds to a 76 px rail on macOS, 44 px elsewhere, below 160 px).

- **Left: sidebar column** (`#150e2b`):
  - **Top block**, 46 px: on macOS the traffic-light row leaves the right side for one 26 px icon button (fold/hide/expand); elsewhere a 28 px search field ("Search or run", app icon 16 px, `⌘K`/shortcut hint when width ≥ 210) sits left of the toggle. On the rail only the centred toggle (or rail) is drawn.
  - **Spaces list**, half of the remaining height: "Spaces" heading 11.5px dim with a `+` button (26 px), then rows 30 px tall (28 px for worktrees), 8 px side padding, 7 px radius. Each row: an 18 px sprite slot, 16 px sprite (`<name>.webp`, opacity 0.82 when inactive), 13 px space name (foreground when active, muted otherwise), then, only when unusual, an 11.5 px dim git tail (`repo · branch`, `↑ahead`, `↓behind`, max 110 px for the text). Active row is `#33246a`; hover is `#2a1d52`.
  - **Agents list**, the other half: same structure as the shipped `sheet-side` Agents list (`agents.js` is unchanged), a 30 px heading "Agents" plus count and a red "N need you" when some are blocked, and a sort button (grouped-by-space vs priority) that opens the shipped `agents` popup. Agent rows show the tab/agent label, status mark (blocked: red "Needs you" pill or "!"; working: 12 px cyan `spinner.svg` turning every 900 ms; done: 7 px mint dot; idle: 7 px 1.5 px outline ring in `#9d92c7`), and focus the pane on click. The rail shows one centred mark per agent.
  - **Footer**, 32 px, hairline top border: machine switcher button (monitor/server icon, label 12.5 px muted, chevron) and Settings icon button; a 5 px accent dot appears on Settings when an app update is ready/available. Rail: two centred 22 px icon buttons.
- **Right: work column**: the shipped `sheet-tabs` tab strip (46 px) above an 8 px-guttered row holding the main terminal sheet (`files` and `changes` sit in a hidden 368 px panel stack, `bare: true`).

**Space menu popup** (216×372, `#1f1540`, 5 px padding, 12.8 px text): items 31 px tall with hover/selected backgrounds, 14 px icons, 7 px radius. Entries: Rename, New worktree / Open worktree (plus Remove worktree for linked worktrees), **Sprite** (with a 14 px invader icon and a chevron; expanded it reveals a 6×4 grid of 28 px cells with 18 px static SVG sprites, selected cell `#33246a`), a hairline separator, Close. A machine menu (220×320) opens from the footer.

## How it behaves

- **Spaces**: click selects (`space.select`); right-click opens the space popup at the cursor; press-and-drag reorders (`space.move` to the target's index + 1), with an accent insertion line and 0.5 opacity on the dragged row; a thin git refresh runs at most every 250 ms (`checkNew`), machine list every 15 s, and only while `window()?.visible`. The git tail appears only when the branch is not `main`/`master`/the space name and the repo is not the space's own name; an active repo is re-checked every 60 s while the window is active.
- **Agents**: unchanged from the shipped `sheet-side` mod — click focuses the pane (`pane.focus`), blocked agents rank first, helpers can be folded, pin/peek work as shipped.
- **Space popup keys**: Up/Down move the item highlight; Enter runs the highlighted item or, while the Sprite grid has a keyboard selection, picks that sprite; Esc closes the Sprite grid first, then the popup; in the Sprite grid, Left/Right move across the flat 24-sprite list, wrapping. Picking a sprite writes `shared.json` → `space.sprites[spaceId] = name` and closes the popup.
- **Top bar / footer**: Search runs `app.palette` (palette command); the sidebar toggle folds to the rail or hides the sidebar (resizing via `layout.resize`, remembering width in shared `["sidebar.width", layoutName]`); the footer opens the machines menu (220×320; switch machine, Add machine via the `machine-add` overlay, Manage machines via Settings' machines section) and Settings runs `app.settings`.
- **Sprites**: a manual pick wins, else the first matching keyword on the space name, else a stable hash of the space id. In the expanded list sprites are 16 px `<name>.webp`; in the rail they are 18 px `<name>-r.webp` inside 32×26 px cells with a 10 px status glyph `●` (blocked or done) / `·` at bottom-right. Menus, picker, and `herdr-app check` use static `<name>.svg` frame 0.
- **Idle animation**: every sprite is a looping animated WebP played natively by GPUI (no timer, no redraw; pauses when the window is not shown). Loop lengths and motions: ghost 1.83 s float + blink; invader 0.92 s arm wave; cat 1.91 s blink + ear flick; sushi 0.72 s bob; footprints 0.76 s stride; house 1.52 s door light flicker; note 0.76 s sway; robot 1.3 s antenna blink; star 0.86 s glint; heart 0.96 s double-beat; slime 0.88 s squish; smile 1.28 s blink; fire 0.96 s flame flicker; rocket 0.4 s flame flash; flower 1.2 s bloom; penguin 1.24 s blink; mushroom 0.86 s bob; pacman 0.34 s chomp; pokeball 0.93 s button glow; creeper 1.4 s squint; eiffel 0.98 s sparkle; torii 1.32 s lantern glow; pyramid 0.95 s glint; monas 1.52 s flame flicker.

## Built from

**Layout node tree** (`layouts/neon-arcade.json`, clone of `main` v0.1.21, options `pane_gaps: off|4|8|12`, `sidebar_button: rail|hide`, `helpers: show|folded`):

```
row root
├─ column sidebar (size 268px)
│  ├─ block sidebar-top (46px)          → arcade-side {part:"top"}
│  ├─ column sidebar-lists
│  │  ├─ block spaces (weight 1)        → arcade-side {part:"spaces"}
│  │  └─ block agents (weight 1)        → arcade-side {part:"agents"}
│  └─ block sidebar-footer (32px)       → arcade-side {part:"foot"}
└─ column work
   ├─ block tabs (46px)                 → sheet-tabs (shipped)
   └─ row work-body
      ├─ row sheet-left-margin (8px, hidden)
      ├─ row sheet
      │  ├─ block main
      │  └─ column panel (368px, hidden)
      │     └─ stack panel-body
      │        ├─ block files   → files {bare:true} (shipped)
      │        └─ block changes → changes {bare:true} (shipped)
      ├─ row sheet-right-margin (8px)
      └─ (work-bottom row, 8px)
```

**Mod `mods/arcade-side/`** (`mod.json`: `{"place":"none","cloned_from":{"name":"sheet-side","version":"0.1.21"}}`) is a clone of `sheet-side` 0.1.21. `main.js`, `sidebar.js`, and `agents.js` differ from the shipped mod only in the overlay name (`arcade-side` instead of `sheet-side` in the machines popup). `spaces.js` and `menus.js` replace the old status-dot/Color-mark system with sprites:

- `main.js` — `SheetSide` view. Props: `part` decides top/spaces/agents/foot; `props().menu` renders `SidebarMenu` instead. Uses `herdr`: `layout`, `window`, `keys`, `spaces`, `agents`, `updates`, `theme`, `run`, `openOverlay`, `checking`; `gpui-kit`: `View`, `div`, `image`; `gpui-base`: `h_flex`, `v_flex`, `ScrollHandle`. Icons come from shipped `mods/workspace-chrome/<name>.svg` via `svg().text_color(...)`.
- `sidebar.js` — `SIDEBAR` id, default width 268, expanded threshold 160, rail width 76 (macOS) / 44, fold/hide/show helpers; runs `layout.resize`, `layout.hide`, `layout.show`; stores width in shared `["sidebar.width", name]`.
- `spaces.js` — `SPRITES` (24 names, row-major order in the 6-wide grid), `SPRITE_ROWS = 6`, `SPRITE_LABELS`, `ANIMATED` (Set of all 24), `KEYWORD_SPRITES`, `hashSprite`, `spriteFor(w)`, `spriteImage(name, size)`, `spriteMark(w, size, dim)`; `SpaceList` class with git refresh (`exec("git", ["rev-parse", ...])`, `exec("git", ["rev-list", "--left-right", "--count", "HEAD...@{upstream}"])`), `coreMachines()` via `hc(["machine", "ls", "--json"])`, reconnect via `hc(["machine", "rm"|"add", ...])`, `watchFolder`, `openOverlay({mod:"arcade-side", kind:"popup", width:216, height:372, props:{menu:"space", space:w.id}})`. Commands called: `app.palette`, `space.new`, `space.select`, `space.move`, `space.rename`, `space.close`, `mod.open` (`machine-add`), `app.settings`, plus the shipped `worktree` dialog overlay. Imports from `herdr`: `spaces, machines, panes, run, openOverlay, exec, hc, shared, watchFolder, window, checking`; `gpui-kit`: `div, image, svg`; `gpui-base`: `v_flex, h_flex`.
- `menus.js` — `SidebarMenu` for `menu: "space"` and `menu: "machines"`; `formatShortcut`; `icon()` helper pointing at `mods/workspace-chrome/<name>.svg`. Sprite picker loops `SPRITES` in chunks of `SPRITE_ROWS`, renders `image("mods/arcade-side/pixels/<name>.svg").size(18)`, calls `setShared("space.sprites", ...)` and `closeOverlay`. Other commands: `space.rename`, `space.close`, `space.select`, `space.new`, `app.settings`, `mod.open` (`machine-add`); opens the `worktree` dialog overlay.
- `agents.js` — shipped `sheet-side/agents.js`, untouched. Uses `agents`, `terminals`, `panes`, `focused`, `spaces`, `hc`, `run`, `shared`, `setAgentOrder`, `window`, `layoutOptions`; spinner uses `.spin(900)`; commands `pane.focus`, `terminal.peek`, `terminal.pin`, plus `hc(["label", address, "herdr.pinned=…"])`.
- `pixels/` — 24 base SVGs (`<name>.svg`, each 8×8 `<rect>`s in a 64×8 or similar viewBox with the palette `W K P C M R Y B N D G`), 28 extra frame SVGs (`<name>-2.svg`, `<name>-3.svg` for ghost, cat, fire, monas; one extra for the other 19), 48 animated WebP built by `pixels/build.mjs` (`LOOPS` table there), and `pixels/build.mjs` itself (Node + `img2webp`, zlib PNG writer, validates 8-char rows and known colors).
- Fonts — `fonts/OpenMonoNerd-{Regular,Bold,Italic,BoldItalic}.ttf` (OpenMono Nerd v1.002, SIL OFL 1.1; `OFL.txt`, `NERD-FONTS.md`, `licenses/` included). Herdr loads `.ttf`/`.otf` from the home's `fonts/` folder at start and theme change.

Programs run at runtime: `git` (rev-parse, rev-list) and `hc machine ls/add/rm --json`. No network access from the mod.

## Watch out

- **Popup height is hard-coded**: the space menu overlay is 216×372 in `spaces.js` `menu(w)`. That fits the menu items (Rename, worktree rows, Sprite row, Close) plus 4 rows of 6 sprites at 30 px + 2 px gap + 6 px padding. Adding a sprite row needs +33–38 px there, otherwise the bottom row clips (or make the popup scroll).
- **`SPRITE_ROWS` must divide the grid cleanly**: `menus.js` chunks `SPRITES` by `SPRITE_ROWS` for rows, but keyboard Left/Right cycles the flat `SPRITES` array, not row-major 2D navigation. Keep `SPRITES` in row-major order so the grid and keyboard agree.
- **Animated WebP sizes are baked**: `build.mjs` emits 128×128 for rows (drawn at 16 px, 8× the 8 px grid) and 144×144 for the rail (18 px, 9×). `spriteImage` selects the `-r` variant when `size >= 18`; don't call it with other sizes or you get an 18 px file in a 16 px slot or vice versa. `image()` preserves full color; do not replace with `svg()` (which tints to text color).
- **`checking()` must stay static**: `spriteImage` falls back to `<name>.svg` when `checking()` is true (no animated decode during `herdr-app check`); menus and picker always use static SVGs. Keep `ANIMATED` in `spaces.js` and `LOOPS` in `pixels/build.mjs` in sync.
- **`build.mjs` needs `img2webp`** (Homebrew `webp`). It reads `COLORS` and validates every SVG grid is 8×8 with allowed palette letters; a bad color key makes it throw. `scripts/build-showcase.mjs` additionally reuses `LOOPS` from `build.mjs` by regex + `new Function` and samples a 2.4 s loop at 50 ms (sprites with non-divisor periods jump slightly at the README loop boundary; the real WebPs loop seamlessly).
- **Asset paths are literal** under `mods/arcade-side/`: if you rename the mod folder, update the `mod` name in `layouts/neon-arcade.json`, the `arcade-side` overlay names in `main.js`/`spaces.js`/`menus.js`, and `mods/arcade-side/pixels/...` strings in `spaces.js`/`menus.js`.
- **Clone bookkeeping**: `mod.json` and the layout's `cloned_from` pin version 0.1.21. Shipped mods (`sheet-tabs`, `files`, `changes`, `workspace-chrome`, `agents`, `worktree`, `machine-add`) must exist; on a newer Herdr check that their names/props still match. Do not edit shipped mods — the mod is a personal clone.
- **Sidebar width is a click, not layout state**: 268 px in the JSON is the default; resizing stores `["sidebar.width", "neon-arcade"]` in `shared.json` and the live pixel size in `layouts/.state/`. A fresh install starts at 268 px.
- **Fonts**: without `fonts/OpenMonoNerd-*.ttf` in the Herdr home (or system fonts), terminal falls back to JetBrains Mono and UI to Geist; nothing breaks. Restart or toggle a look setting after adding fonts if they do not appear.
- **No `shared.json`/`settings.json` changes are required**: picks (`space.sprites`) and width are optional shared state; legacy `space.colors` is ignored. `gpui-kit.d.ts` is omitted from the repo (generated per app version).

## Done when

- `herdr-app check <home>/mods/arcade-side` prints `check passed` and exits 0.
- `herdr-app do layout.switch '{"name":"neon-arcade"}'` returns `{"ok": true}`; `herdr-app status` reports `"layout": "neon-arcade"` and `"errors": []`, with no `*.error` files in the Herdr home.
- The expanded sidebar and folded rail show the 24 sprites (animated WebPs) in place of status dots; a space named e.g. `sushi-note` gets sushi, `cat-watch` gets the cat, `deploy` gets the rocket; right-click → Sprite shows the 6×4 grid, picking one updates the sidebar and survives a restart; renamed/closed spaces still work.
- Taking two `herdr-app shot` screenshots a few hundred ms apart while the window is frontmost shows different sprite frames in the sidebar and rail.
- `herdr-app do layout.switch '{"name":"main"}'` (or `ctrl+shift+l`) switches back to the stock look without errors.
