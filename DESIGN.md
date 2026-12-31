---
name: SquarePegIT
description: Small tools you reach with one key. A function-key template in keyboard plastic.
colors:
  page: "#e3e6ea"
  sheet: "#f3f5f8"
  cap: "#fcfdfe"
  cap-edge: "#c2c8d0"
  cap-skirt: "#a9b0ba"
  well: "#c8cdd5"
  ink: "#151615"
  ink-2: "#474944"
  rule: "rgba(21, 22, 21, 0.16)"
  rule-strong: "rgba(21, 22, 21, 0.55)"
  page-dark: "#0c0c0d"
  sheet-dark: "#18181b"
  cap-dark: "#26262a"
  cap-edge-dark: "#34343a"
  cap-skirt-dark: "#141418"
  well-dark: "#070708"
  ink-dark: "#f1f1ee"
  ink-2-dark: "#a6a7a2"
  rule-dark: "rgba(241, 241, 238, 0.14)"
  rule-strong-dark: "rgba(241, 241, 238, 0.5)"
  spit: "#b04805"
  spit-dark: "#ff8a3d"
  spit-fill: "#ec6a12"
  stash: "#5b34cc"
  stash-dark: "#a98dff"
  stash-fill: "#6b3fe0"
  snap: "#c41d50"
  snap-dark: "#ff6f93"
  snap-fill: "#e0245e"
  voy: "#0b5f59"
  voy-dark: "#5fd0c3"
  voy-fill: "#0e6e68"
  on-fill: "#ffffff"
typography:
  display:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(2.25rem, 1.4rem + 3.2vw, 3.875rem)"
    fontWeight: 800
    lineHeight: 1.08
    letterSpacing: "-0.025em"
  headline:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(1.75rem, 1.2rem + 2vw, 2.9rem)"
    fontWeight: 750
    lineHeight: 1.08
    letterSpacing: "-0.025em"
  slot-title:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(2rem, 1.4rem + 1.6vw, 2.75rem)"
    fontWeight: 750
    lineHeight: 1.08
    letterSpacing: "-0.025em"
  title:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "1.25rem"
    fontWeight: 700
    lineHeight: 1.08
    letterSpacing: "-0.01em"
  lede:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(1.125rem, 1rem + 0.5vw, 1.375rem)"
    fontWeight: 400
    lineHeight: 1.5
  body:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "1.0625rem"
    fontWeight: 400
    lineHeight: 1.6
  body-sm:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "0.9375rem"
    fontWeight: 400
    lineHeight: 1.6
  label:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "0.75rem"
    fontWeight: 700
    letterSpacing: "0.14em"
  keycap:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 650
    lineHeight: 1
    letterSpacing: "0.04em"
  key-legend:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(0.875rem, 0.7rem + 0.5vw, 1.0625rem)"
    fontWeight: 650
    lineHeight: 1
    letterSpacing: "0.03em"
  key-letter:
    fontFamily: "Archivo, system-ui, sans-serif"
    fontSize: "clamp(1.75rem, 1.2rem + 1.4vw, 2.5rem)"
    fontWeight: 600
    lineHeight: 1
rounded:
  tag: "6px"
  cap: "10px"
  button: "12px"
  key: "14px"
  well: "18px"
  sheet: "22px"
  pill: "999px"
spacing:
  xs: "6px"
  sm: "8px"
  md: "12px"
  base: "16px"
  lg: "24px"
  xl: "36px"
  gutter: "clamp(16px, 4vw, 48px)"
  section: "clamp(64px, 9vw, 120px)"
components:
  keycap:
    backgroundColor: "{colors.cap}"
    textColor: "{colors.ink}"
    typography: "{typography.keycap}"
    rounded: "{rounded.cap}"
    height: "44px"
    padding: "0 0.85em"
  keycap-small:
    backgroundColor: "{colors.cap}"
    textColor: "{colors.ink}"
    rounded: "{rounded.cap}"
    height: "36px"
    padding: "0 0.75em"
  keycap-current:
    backgroundColor: "{colors.cap}"
    textColor: "{colors.spit}"
    rounded: "{rounded.cap}"
  key-large:
    backgroundColor: "{colors.cap}"
    textColor: "{colors.ink}"
    typography: "{typography.key-legend}"
    rounded: "{rounded.key}"
    size: "clamp(64px, 6.2vw, 92px)"
    padding: "12px 14px"
  key-well:
    backgroundColor: "{colors.well}"
    rounded: "{rounded.well}"
    padding: "18px 20px 24px"
  store-button:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.page}"
    rounded: "{rounded.button}"
    height: "54px"
    padding: "8px 18px 8px 14px"
  store-button-unlit:
    backgroundColor: "transparent"
    textColor: "{colors.ink-2}"
    rounded: "{rounded.button}"
    height: "54px"
    padding: "8px 18px 8px 14px"
  template-sheet:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sheet}"
  template-band-stash:
    backgroundColor: "{colors.stash-fill}"
    textColor: "{colors.on-fill}"
    typography: "{typography.label}"
    padding: "10px 34px"
  template-band-snap:
    backgroundColor: "{colors.snap-fill}"
    textColor: "{colors.on-fill}"
    typography: "{typography.label}"
    padding: "10px 34px"
  reference-card:
    backgroundColor: "{colors.sheet}"
    textColor: "{colors.ink}"
    rounded: "{rounded.sheet}"
  switch-option-active:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.page}"
    rounded: "{rounded.pill}"
    padding: "8px 14px"
---

# Design System: SquarePegIT

## Overview

**Creative North Star: "The Function-Key Template"**

The site is the plastic shortcut strip power users kept above their keyboards: a printed sheet with colour-coded legends, die-cut corners and thin rule boxes, with real keycaps poking through it. Each app is introduced by the key you press to summon it, and pressing that key (or clicking the cap) makes the app answer on the page. Nothing floats; everything is either printed on the sheet, sunk into a well, or standing up as a pressable key.

The material is keyboard plastic in two finishes. Light is a cool pale-grey deck with white caps, crisp shadowed skirts and near-black legends. Dark is a black keyboard with charcoal caps and white legends. The house and each product carry one legend colour, the way a printed template codes its function rows. Density is moderate and tactile: big caps at real keyboard scale, short copy, facts set as labelled fields rather than feature cards.

Light and dark are both first-class and follow the system by default, with a three-position slide switch (system, light, dark) in the header. Motion is mechanical first, then the app's own entrance: a key travels down in 90ms, then a drawer slides or a selection draws with an ease-out-expo curve. Reduced motion shows end states.

**Key Characteristics:**
- Real keycaps (skirted, pressable, 3-5px travel) are the primary interactive object, used for nav, shortcuts and reference combos.
- A sheet with die-cut rounded corners, hairline rule boxes and dashed perforations holds the product slots.
- Legend colour codes identity: orange for SquarePegIT, violet for Stash, coral-raspberry for Snapper.
- One family, Archivo, from 800-weight headlines down to wide-tracked uppercase legends.
- Cool neutrals only; no cream, no gradients outside real screenshots and app icons.

## Colors

Cool keyboard greys and charcoals carry everything; three legend colours code the house and its two products, each in a text-safe ink and a solid fill.

### Primary
- **Template Orange** (spit / spit-dark): the SquarePegIT legend, from the logo. Text-safe burnt orange on light, brighter tangerine on dark. Used for the current nav cap, promise labels, list markers, the support email, and the Q&A plus sign.
- **Template Orange Fill** (spit-fill): the full-strength logo orange, used only as the focus ring and text-selection background, never as a text colour.

### Secondary
- **Stash Violet** (stash / stash-dark): Stash's legend, from its icon. Tints the V keycap, Stash node labels, and Stash's text accents.
- **Stash Violet Fill** (stash-fill): the solid band behind Stash's white template legend, the sync diagram's dots, and the iCloud node's 2px border.

### Tertiary
- **Snapper Coral-Raspberry** (snap / snap-dark): Snapper's legend, from its icon. Tints the PrtSc and 1 keycaps and Snapper accents.
- **Snapper Fill** (snap-fill): the solid band behind Snapper's white template legend and the size tag on the capture demo.

### Neutral
- **Deck Grey** (page / page-dark): the keyboard deck, the page background.
- **Template Sheet** (sheet / sheet-dark): the printed sheet: template strip, reference card, sync nodes, contact box, and the slide-switch track.
- **Keycap White** (cap / cap-dark): keycap tops. In dark mode the cap is charcoal, lifted above the black deck.
- **Cap Edge** (cap-edge / cap-edge-dark): the 1px keycap outline and the hairline under raised plates.
- **Cap Skirt** (cap-skirt / cap-skirt-dark): the solid lower face of a key, rendered as a hard offset shadow; also the scrollbar thumb.
- **Key Well** (well / well-dark): the recessed tray the large keys sit in.
- **Legend Ink** (ink / ink-dark): headlines, keycap legends, and the store button's solid face.
- **Secondary Ink** (ink-2 / ink-2-dark): body copy on product slots, captions, facts labels, footer.
- **Rule** and **Strong Rule** (rule, rule-strong, and dark pairs): hairline boxes, table rows, list dividers, dashed perforations and unlit outlines.
- **On Fill** (on-fill): white legends on the product bands and the white logo plate.

### Named Rules
**The Legend Code Rule.** Orange is SquarePegIT, violet is Stash, coral-raspberry is Snapper, teal is Voyagent (from its icon), gold is RoughCut (from its icon). Gold is light, so its band carries dark legends (`--on-cut`) and its text form is the deeper `--cut`. Voyagent has no keyboard shortcut, so its well holds a printed, non-pressable Forward key (`.key--still`) for its one action, forwarding a confirmation. RoughCut's X is printed the same way, because it only works inside the app. A product colour appears only on that product's keys, bands, labels and diagrams; never borrow one product's colour for another or for generic emphasis.

**The Ink-and-Fill Rule.** Every legend colour has a text-safe ink and a solid fill. Ink is for text on the deck and sheet and lightens in dark mode; fill is for solid areas carrying white legends and stays constant across themes.

**The Cool Plastic Rule.** Neutrals stay cool grey on light and neutral near-black on dark. No cream or warm paper, and no colour gradients except inside real screenshots and app icons.

## Typography

**Display Font:** Archivo (self-hosted variable, 100-900, with system-ui, sans-serif)
**Body Font:** Archivo
**Label Font:** Archivo, uppercase and wide-tracked

**Character:** A single grotesque doing everything a printed template does: heavy, tightly tracked headlines; plain, even body; and small bold capitals spaced out like legends stamped on plastic.

### Hierarchy
- **Display** (800, clamp 2.25-3.875rem, 1.08): the one page headline. Balanced wrapping.
- **Headline** (750, clamp 1.75-2.9rem, 1.08): section heads.
- **Slot Title** (750, clamp 2-2.75rem, 1.08): product name in a template slot, set beside its 52px app icon.
- **Title** (700, 1.25rem, -0.01em): node and sub-section heads.
- **Lede** (400, clamp 1.125-1.375rem, 1.5): the line under the display headline, in secondary ink, max 46ch.
- **Body** (400, 1.0625rem, 1.6): running copy, measure 68ch; slot copy max 40ch.
- **Body Small** (400, 0.9375rem): facts, captions, template-top line, footer.
- **Label** (700, 0.75rem, 0.14em, uppercase): template legends naming a field or a strip; 0.6875rem in facts and table heads, 0.8125rem on product bands.
- **Keycap** (650, 0.875rem, 0.04em): legends on small caps; large keys scale to clamp 0.875-1.0625rem, single letters to clamp 1.75-2.5rem at 600.

### Named Rules
**The One Family Rule.** Archivo is the only typeface. Hierarchy comes from weight (400 to 800), size and tracking, never from a second family.

**The Printed Legend Rule.** Uppercase wide-tracked labels name a field ("On", "Price", "Account") or head a strip or card ("Stash · quick reference"). They do not sit above headlines as kickers.

## Layout

Content sits in a centred wrap of min(1240px, 100% minus a clamp(16px, 4vw, 48px) gutter each side). The home hero is a short headline and lede; the template strip then takes the full wrap width as a two-column grid of product slots, divided by a dashed perforation, with a full-width top row carrying the strip legend and the Windows/Mac switch. Product pages lead with a two-column hero (title and keys left, keys block right, store row spanning below).

Sections are separated by clamp(64px, 9vw, 120px) of top padding; section heads hold a 14px gap and 36px bottom margin. Inner spacing steps through 6, 8, 12, 16, 24 and 36px. Lists are hairline-divided rows, not cards: promises, plain lists and the Q&A all use top and bottom rules with 14-16px row padding.

Breakpoints: at 960px the template, maker block, two-up grids and product hero collapse to one column, the perforation turns horizontal, and the sync diagram stacks with vertical dashed links. At 560px nav takes a full row, store buttons go full-width and the reference table becomes stacked rows with inline OS labels. At 480px large keys shrink to 54px.

## Elevation & Depth

Depth is physical and has exactly three levels: printed (flat on the sheet), recessed (inset wells) and raised (keys). Raised objects carry a hard, zero-blur offset shadow in the skirt colour, which is the key's lower face, plus a soft ambient underneath. Pressing a key translates it down and collapses the skirt. The sheet itself gets only a 1px edge line and a very long, very soft drop.

### Shadow Vocabulary
- **Keycap skirt** (`0 4px 0 var(--cap-skirt), 0 7px 12px -4px var(--shade)`): small caps at rest.
- **Keycap pressed** (`0 1px 0 var(--cap-skirt), 0 2px 4px -2px var(--shade)` with `translateY(3px)`): active or key-driven press.
- **Large key** (`inset 0 1px 0 rgba(255,255,255,0.07), 0 7px 0 var(--cap-skirt), 0 12px 22px -8px var(--shade)`): shortcut keys in a well; pressed is `0 2px 0` skirt with `translateY(5px)`.
- **Store button** (`0 4px 0 color-mix(in srgb, var(--ink) 55%, var(--cap-skirt)), 0 8px 16px -8px var(--shade)`): store buttons are keys too.
- **Well inset** (`inset 0 3px 8px var(--shade)`): the tray under large keys.
- **Sheet** (`0 1px 0 var(--cap-edge), 0 30px 60px -40px var(--shade)`): the template strip.
- **Screenshot** (`0 20px 40px -28px var(--shade)`): real app screenshots in the reel.

### Named Rules
**The Skirt Rule.** Hard offset shadows belong only to things you can press: keycaps, large keys and store buttons. Every press is translateY plus skirt collapse in 90ms ease-out. Sheets, cards and nodes never get a hard shadow.

**The Well Rule.** Large shortcut keys never sit loose on the sheet; they stand in a recessed well.

## Shapes

Die-cut corners of a printed reference card, stepped by object size: 22px for sheets and cards, 18px for wells and diagram nodes, 14px for large keys and screenshots, 12px for store buttons and the logo plate, 10px for keycaps, 6px for focus rings and small tags, and full pills for the segmented switches. Borders are 1px hairlines in the rule colours. Dashed lines carry meaning: the perforation between product slots, the dashed sync links, and the outline of a store button that is not live yet.

**The Dashed Means Not-Yet Rule.** A dashed outline on a control means drawn but not pressable (an unlit store key). Solid face plus skirt means live.

## Components

### Keycaps
Tactile, physical, the system's primary control.
- **Shape:** gently rounded square-ish cap (10px), 44px tall (36px small, 32px in reference combos), min-width equal to height.
- **Default:** keycap white face, 1px cap-edge border, ink legend at 650 weight, skirt shadow.
- **Hover:** border darkens to strong rule. **Active / key-driven:** 3px travel with skirt collapse.
- **Current page:** legend turns template orange.
- **Use:** header nav, policy tabs, every shortcut in the reference card.

### Large Keys (signature)
The shortcut that summons each app, at real keyboard scale.
- **Shape:** 14px corners, clamp(64px, 6.2vw, 92px) square; wide modifiers are 1.5u.
- **Legend:** top-left for modifier words (with a small secondary sub-legend, e.g. "Print Screen"), centred for single letters and Mac symbols. The action key's legend takes its product's colour.
- **Behaviour:** pressing the real shortcut or clicking depresses every cap in the set by 5px, then triggers the app's own response (Stash drawer slides up; Snapper dims the page and draws a selection with corner brackets, size tag and toolbar).
- Always sits in a **Key Well**: 18px corners, well colour, inset shadow, 18px 20px 24px padding.

### Store Buttons
- **Live:** a key in legend ink with deck-coloured text, 12px corners, 54px min height, a 24px line icon, a small uppercase platform label over the bold store name; 3px press travel.
- **Unlit:** transparent, secondary ink, 1.5px dashed strong-rule outline, no shadow, default cursor, label suffixed "· coming soon". Switched on per store from one config.

### Template Strip (signature)
- **Sheet:** template-sheet colour, 1px rule border, 22px corners, clipped overflow, sheet shadow.
- **Top row:** strip legend left, Windows/Mac segmented switch right, hairline below.
- **Slots:** each opens with a solid product band (fill colour, white label legend, 10px 34px), then a body of well, slot title with icon, copy, labelled facts, and the store row pinned to the bottom.

### Reference Card
- **Style:** sheet colour, 1px strong-rule border, 22px corners; a header row with a label legend; a full-width table with hairline rows, uppercase label column heads, the action name bold with a secondary description beneath, and keycap combos per OS.
- **Mobile:** rows stack with inline OS labels.

### Segmented Switches
- **Style:** pill track in sheet colour with a 1px rule border and 3px inset; options are transparent with secondary ink; the pressed option is solid ink with deck-coloured text.
- **Use:** the Windows/Mac key switch and the three-position theme switch (16px line icons, 34x30px options).

### Navigation
- Logo on a white plate (12px corners, edge line and soft drop) at top-left; nav caps and the theme switch right-aligned, wrapping to a full row under 560px. Footer is a strong-rule top border with secondary-ink links that underline and darken on hover.

### Help pages
- Index: search field, then topic groups in two columns of hairline rows. Topic: a group list on the left (a fold-out on phones), one column of text on the right, current topic in the product's colour. Keys are small caps (`kbd.cap`).
- The words come from the app's own repository, so edit them there, never in `src/roughcut-help/`.

### Lists and Q&A
- Hairline-divided rows. Promise rows pair an orange label legend (min 92px) with plain text. Q&A summaries are 650 weight with an orange plus that becomes an en dash when open.

## Do's and Don'ts

### Do:
- **Do** introduce every app by its real default shortcut, rendered as large keys in a well, with the action key in the product's legend colour.
- **Do** give every pressable control a skirt and a 90ms press (translateY 3px for caps and store buttons, 5px for large keys).
- **Do** use the ink variant of a legend colour for text and the fill variant only for solid bands, dots and borders carrying white legends.
- **Do** set facts as labelled fields (uppercase label legend plus plain value) and lists as hairline-divided rows.
- **Do** ship both themes from the same tokens and default to the system setting, with the system/light/dark switch in the header.
- **Do** honour reduced motion by showing end states with no transitions.

### Don't:
- **Don't** use a floating device mockup or a grid of feature cards; the template strip and reference card carry that job.
- **Don't** put hard offset shadows on sheets, cards or nodes; they belong only to pressable keys.
- **Don't** use cream, warm paper tones or decorative gradients; gradients appear only inside real screenshots and app icons.
- **Don't** introduce a second typeface.
- **Don't** use a product's legend colour outside that product, or the orange fill as a text colour.
- **Don't** place uppercase label legends above headlines as kickers.
- **Don't** link store buttons anywhere but the official stores; an unlinked store stays an unlit dashed key.
