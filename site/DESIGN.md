# Lumora Gifts: Design guide

One page that sets the look of the whole site. All values live as CSS variables in `styles.css`. Change them there and every page updates.

## Colours
| Name | Value | Used for |
|---|---|---|
| Primary | #0E4D52 | Links on hover, quote section, brand name |
| Primary dark | #0A3A3E | Top bar, hero overlay |
| Accent | #B8962E | Buttons, offer banner, feature borders |
| Ink | #16202A | Body text, footer background |
| Muted | #566170 | Secondary text, descriptions |
| Background | #FFFFFF | Page background |
| Alt background | #F3F5F4 | Alternate sections |
| Line | #DDE3E1 | Borders and dividers |

## Fonts
- Headings: Fraunces (weights 600 and 700)
- Body: Manrope (weights 400, 600, 700 and 800)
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
- **Button**: link styled as a button, one function `Button(text, href, variant)`
- **Section title**: heading with a one-line description, left aligned
- **Card**: white, 1px border, 12px radius, 4:3 image, name and short text
- **Grid**: 4 columns on desktop, 3 on tablet, 2 on mobile
- **Header**: top bar, sticky navigation, menu button on small screens
- **Footer**: dark background, four columns, WhatsApp button fixed bottom right

## Page structure (home)
Hero, intro with image carousel, offer banner, top categories, new arrivals, top brands, behind the scenes, request a quote, footer.

## Breakpoints
- 1024px: grids go to 3 columns
- 900px: navigation becomes a menu button
- 768px: grids go to 2 columns, sections stack
- 480px: footer and brands use fewer columns
- Tested at 360px, 768px and 1280px

## Motion
- Only hover colour changes and the image carousel
- Reduced motion is respected

## Data
- Real data comes from the PHP API (`api/categories.php`, `api/products.php?new=1`, `api/brands.php`)
- Mock data in `site/mock/mock-data.js` is used if the API fails
- Switch with `USE_API` in `components.js`