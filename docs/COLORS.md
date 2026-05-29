# Color system — Muzna / Fashion Store

Single source of truth in code: [`lib/core/theme/app_colors.dart`](../lib/core/theme/app_colors.dart)  
Global theme: [`lib/core/theme/app_theme.dart`](../lib/core/theme/app_theme.dart)

## Brand palette

| Color | Hex | Where it is used |
|-------|-----|------------------|
| **Navy Primary** | `#1A2A4E` | Theme seed (light), login/home/product hero gradients, category chips (selected), input focus border |
| **Navy Dark** | `#0F1925` | Titles, app bar text, dark gradients, cart dark button |
| **Purple Text** | `#2D1B2E` | Global app bar text, home product names |
| **Gold Accent** | `#D4A574` | Buttons, prices, stars, icons, progress bars, borders, selected chips |
| **Gold Dark** | `#C89850` | Gradient partner with gold (headers, CTAs) |
| **Surface Light** | `#F5F5F5` | Product image placeholders, profile scaffold |
| **Text Dark / Medium** | `#424242` / `#626262` | Body text (`ThemeData` only) |
| **Navy Input** | `#1F2E45` | Login input backgrounds |
| **White** | `#FFFFFF` | App bars, cards, button labels on gold, hero text on navy |
| **Greys** | Material `Colors.grey[…]` | Secondary text, dividers, borders, disabled states |
| **Status colors** | Material `orange`, `blue`, etc. | Order tracking stages only (`track_orders_screen.dart`) |
| **Red / Green** | Material | Cart badge, errors; delivered / success |

## Gradients

| Name | Colors | Used in |
|------|--------|---------|
| Navy hero | `#1A2A4E` → `#0F1925` | Home, product list, profile header |
| Login backdrop | `#0F1925` → `#1A2A4E` | Login screen |
| Gold CTA | `#D4A574` → `#C89850` | Login button, cart/checkout headers, track orders, Add to Cart |

## Web

| File | Value |
|------|-------|
| `web/manifest.json` | `theme_color` / `background_color`: `#1A2A4E`, `#FFFFFF` |

## Phase 2 (Firebase)

No backend color tokens in this repo. Reuse the same hex values for admin UI and email templates when added.

## Contrast (quick reference)

| Pair | WCAG |
|------|------|
| Gold `#D4A574` on white | ~2.2:1 — not for small body text |
| White on navy `#1A2A4E` | ~16.8:1 — AAA for hero copy |
| Purple text `#2D1B2E` on white | ~14.5:1 — AAA for titles |

## Maintenance

- Add new brand colors only in `app_colors.dart`.
- Prefer `Theme.of(context)` for body styles; use `AppColors` for brand accents in feature screens.
- Keep this file and `README.md` in sync when the palette changes.
