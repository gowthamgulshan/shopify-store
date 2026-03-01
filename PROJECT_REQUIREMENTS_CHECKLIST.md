# Premium D2C Fashion - Requirements Checklist

Source: `C:\Users\Gxlu\Downloads\Shopify_Developer_Requirement.docx`

## 1. Completed in theme code

- Platform/theme foundation: Shopify Liquid theme structure is present (`assets`, `config`, `layout`, `sections`, `snippets`, `templates`, `locales`).
- Homepage custom structure implemented:
  - `hero-video`
  - `featured-collections-grid`
  - `interstitial-banner`
  - `brand-story`
  - Configured in `templates/index.json`.
- Required templates/pages exist in theme:
  - Home, collection, PDP, cart, blog/article, search, account/auth templates
  - About template: `templates/page.about.json`
- PDP baseline features are present through Dawn components:
  - gallery, title, price, variant picker, add to cart, collapsibles.
- SEO baseline covered:
  - meta tags snippet, heading structure, editable metadata support via Shopify admin.
- Performance baseline covered:
  - responsive images, lazy loading patterns, CDN usage by Shopify theme architecture.
- Theme packaging script updated to use Shopify CLI:
  - `create-theme-zip.ps1`

## 2. Must be done in Shopify Admin (manual, not code-only)

- Create navigation menu exactly:
  - Men, Women, All
- Create manual collections:
  - Evergreen, Trending, Unique
- Assign those collections to homepage Featured Collections section.
- Create policy pages and configure policies:
  - Shipping, Returns/Refund, Privacy, Terms
- Create About page content and assign About template.
- Configure checkout:
  - Guest checkout enabled
  - Accounts optional (no forced login)
- Configure payments:
  - Razorpay / UPI / Cards / Net Banking / COD (as applicable)
  - Shopify Payments / Stripe / PayPal (if required for region)
- Configure shipping zones, taxes, inventory, order/refund flows.

## 3. Requires app selection/approval

- Social SSO (Google/Facebook) is not native Shopify core for classic customer accounts.
- Use an approved social login app only after written approval.
- Install SEO app only if needed and approved.

## 4. QA required before handover

- Responsive QA:
  - Desktop: 1440, 1280
  - Tablet
  - Mobile iOS + Android
- Functional QA:
  - Add to cart
  - Cart updates
  - Checkout completion (test mode)
  - Guest checkout
  - Policy links
- Performance QA:
  - Optimize media uploads (prefer WebP where possible)
  - Remove any unused app scripts

## 5. Submission package notes

- Use Shopify CLI package zip for upload:
  - `shopify theme package --path .`
- Current generated package name follows `theme_name`:
  - `Premium D2C-1.0.0.zip`
- Theme/preset naming in config currently aligned:
  - `config/settings_schema.json` -> `theme_name: Premium D2C`
  - `config/settings_data.json` -> `current/preset: Premium D2C`

## 6. Final delivery checklist

- No unapproved apps installed
- No locked sections
- No external hosting dependencies
- Theme backup created
- Screenshots/screen recording captured
- Handover walkthrough prepared
