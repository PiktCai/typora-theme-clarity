# Design Notes

Clarity studies the real design tokens of both **Notion** and **ChatGPT** and reconciles them for **pure Markdown** in Typora V2 (`theme.toml`).

Notion is a block-property rich-text editor where users can manually recolor blocks or add icons, whereas Typora and ChatGPT render pure Markdown semantics. Clarity picks whichever convention works best under pure-Markdown constraints.

## What Comes from Notion

- **“Tight inside, airy between” rhythm**: `15px` body with tight `1.54` line-height inside paragraphs paired with `0.85rem` inter-paragraph spacing, so paragraphs stay dense yet breathe cleanly.
- **Heading scale & asymmetrical margins**: `H1 1.875em` → `H4 1.125em` with generous top spacing and tight bottom coupling to the content below.
- **Warm neutral palette**: `#f9f8f7` warm sidebar, `#2c2c2b` warm charcoal ink, `#f7f6f3` warm sand code blocks (`10px` radius, borderless), and `#191919` / `#202020` dark surfaces.
- **Distinct inline emphasis channels**: Because pure Markdown has no per-word color picker, `**bold**` (weight `600`), `` `inline code` `` (coral `#cf5148`), and `==highlight==` (soft cream `#f9f3dc`) provide three non-competing visual layers.
- **Pastel rounded Callouts**: Typora V2's 5 GitHub Alerts (`NOTE`, `TIP`, `IMPORTANT`, `WARNING`, `CAUTION`) styled as `10px` rounded pastel Notion Callout cards.
- **Full-grid editable tables**: Unlike read-only chat outputs, Typora is a live editor where full vertical and horizontal cell borders are essential for locating and editing cells. Clarity uses Notion's crisp `grid` tables (`#e6e5e3` / `#383836` borders) with warm header shading (`#f7f6f3` / `#252525`), calm `500` header weight, a `0.92em` cell scale, and subtle warm row hover.
- **Micro-craft**: Crisp `2.5px` checkboxes with `1.5px` stroke, muted strikethrough on completed to-dos, and warm YAML frontmatter cards.

## What Comes from ChatGPT

- **CJK-friendly system font stack**: `-apple-system` → `PingFang SC` / `Hiragino Sans GB` / `Noto Sans CJK SC` so both Chinese curly quotes (`“”`) and corner quotes (`「」`) render properly, paired with native light-mode font smoothing (`auto`) and dark-mode grayscale antialiasing.
- **Muted editorial blockquotes**: In pure Markdown, `>` carries secondary/quoted voice without a manual color picker, so `$muted` text + a `4px` soft translucent bar separates cleanly from main prose.
- **Subtle dotted links & tabular ordered lists**: Dotted link underlines that turn solid accent on hover, plus `600` tabular numerals for ordered lists.
- **Modern Codex syntax palette**: Bundled `clarity-light.json` and `clarity-dark.json` TextMate themes for Typora V2's Shiki highlighter.

## Typora V2 Architecture

- All layout geometry (sizes, margins, line-height, content width) lives strictly in `clarity/theme.toml`, keeping Typora V2's virtualized long-document scrolling smooth and preserving Word / PDF / HTML export fidelity.
- `clarity/theme.css` is strictly decoration-only.
- Includes [docs/showcase.md](./showcase.md) for inspecting all Markdown elements side-by-side.
