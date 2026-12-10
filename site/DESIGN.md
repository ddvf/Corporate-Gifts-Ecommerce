# Alqoud Gifts: Design guide

One page that sets the look of the whole site. The values live as CSS variables in `styles.css`. Change them there and every page updates.

## Colours
| Name | Value | Used for |
|---|---|---|
| Primary | #0E4D52 | Brand name, links on hover, quote section |
| Primary dark | #0A3A3E | Hero overlay, dark panels |
| Accent | #B8962E | Buttons, offer banner, feature borders |
| Ink | #16202A | Body text, footer background |
| Muted | #566170 | Secondary text, descriptions |
| Background | #FFFFFF | Page background |
| Alt background | #F3F5F4 | Alternate sections |
| Line | #DDE3E1 | Borders and dividers |


## Fonts
- Headings: Fraunces (serif, falls back to Georgia), weights 600 and 700
- Body: Manrope (sans-serif, falls back to system-ui), weights 400 to 800
- Both fonts are loaded from `assets/fonts/` with `@font-face` and `font-display: swap`
- Small text 14px, body 16px, large 20px
- Section titles 26 to 36px, hero title 35 to 64px (fluid)
- Body line length stays under 70 characters

## Buttons
- Padding 14px 28px, radius 6px, bold text
- Main: gold fill with dark text
- Outline: white border and white text on dark backgrounds
- Hover: dark fill with white text
- Keyboard focus: 3px gold outline

## Spacing
- Multiples of 8: 8, 16, 24, 48, 80 px
- Section padding 80px on desktop, 48px on mobile
- Content width up to 1200px, centred

## Components
- **Button**: link styled as a button, `Button(text, href, variant)`
- **Section title**: heading with a one-line description, left aligned
- **Card**: white, 1px border, 12px radius, 4:3 image, name and short text
- **Grid**: 4 columns on desktop, 3 on tablet, 2 on mobile
- **Header**: sticky navigation, search box, menu button on small screens
- **Footer**: dark background, four columns

## Home page structure
Hero, intro with image carousel, offer banner, top categories, new arrivals, behind the scenes, custom branding, footer.

## Breakpoints
- 1024px: grids go to 3 columns
- 900px: navigation becomes a menu button
- 768px: grids go to 2 columns, sections stack
- Tested at 360px, 768px and 1280px

## Motion
- Hover colour changes and the image carousel only
- Reduced motion is respected

## Data
- Categories and new arrivals come from the PHP API (`categories.php` and `products.php?new=1`) or the public homepage JSON on GitHub Pages.
- If the API fails, each section shows a short message instead of breaking the page
