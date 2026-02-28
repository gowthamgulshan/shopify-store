# Premium D2C Fashion - Implementation Guide

## Theme Overview

This theme is based on Shopify Dawn and customized for a premium, minimalist denim-first D2C fashion brand. It delivers a high-fashion editorial experience with full responsiveness.

---

## Setup Checklist

### 1. Navigation Menu

Create a **Main menu** in Shopify Admin (Navigation) with links:

- **Men** → Link to Men's collection (e.g. `/collections/men`)
- **Women** → Link to Women's collection (e.g. `/collections/women`)
- **All** → Link to All products (e.g. `/collections/all`)

Ensure the menu is assigned as the "Main menu" in the header section settings.

### 2. Collections

Create three manual collections for the homepage Featured Collections section:

- **Evergreen** – Core, always-available products
- **Trending** – Currently popular items
- **Unique** – Limited or special pieces

Assign these collections in Theme Customizer → Homepage → Featured Collections section.

### 3. Policy Pages

In Shopify Admin → Settings → Policies, add or edit:

- Shipping policy  
- Refund policy  
- Privacy policy  
- Terms of service  

These will appear in the footer when "Show policy links" is enabled in the footer section.

### 4. About Page

Create a page with handle `about` and assign the **About** template. Add your brand story content.

---

## Payment Setup

### Razorpay (India)

1. Install **Razorpay Secure** from the Shopify App Store  
2. Get approval before installing (per project requirements)  
3. In Admin: **Settings → Payments → Alternative payments**  
4. Select **Razorpay** and enter Key ID and Key Secret  

Razorpay supports UPI, Cards, Net Banking, and other Indian payment methods.

### International Payments

- **Stripe / PayPal** – Enable via Shopify Payments or third-party apps  
- **Shopify Payments** – Enable in Settings → Payments for supported regions  

### Guest Checkout

- Go to **Settings → Checkout**  
- Enable **Guest checkout**  
- Ensure "Accounts are optional" is selected  

### Cash on Delivery

- Add COD as a manual payment method in Settings → Payments if your plan and region support it  

---

## SSO (Google/Facebook Login)

Shopify does not offer native SSO. Use a third-party app such as:

- **Oxi Social Login** (recommended)  
- **DevCloud Social Login**  
- **Open SignIn**  

Obtain written approval before installing, per project requirements.

---

## SEO

### Already Implemented

- Editable meta titles and descriptions per page/product/collection  
- Correct heading hierarchy (H1, H2, H3)  
- Image `alt` tags from product/collection data  
- SEO-friendly URLs (Shopify default)  
- Canonical URLs  

### Do Not Modify

- `sitemap.xml` – managed by Shopify  
- `robots.txt` – managed by Shopify  

### Recommendations

1. Set unique meta titles and descriptions for all main pages  
2. Use descriptive product titles and image alt text  
3. Add structured data if needed via an SEO app (with approval)  

---

## Performance

- Images use Shopify CDN with responsive `srcset`  
- Lazy loading on below-the-fold images  
- Minimal custom JavaScript  
- Defer non-critical scripts  

### PageSpeed Tips

- Upload images in WebP when possible  
- Use Shopify’s built-in image optimization  
- Avoid excessive third-party apps  

---

## QA Checklist

### Responsiveness

- [ ] Desktop: 1440px, 1280px  
- [ ] Tablet: 768px, 1024px  
- [ ] Mobile: 375px, 414px (iOS and Android)  

### Functional Testing

- [ ] All navigation links work  
- [ ] Product add-to-cart works  
- [ ] Cart page displays correctly  
- [ ] Checkout flow completes (use test mode)  
- [ ] Guest checkout works  
- [ ] Policy pages are linked and load  

### Visual

- [ ] No layout breaks or overlapping content  
- [ ] Images load and scale correctly  
- [ ] Text is readable and accessible  

### Before Go-Live

- [ ] Full theme backup  
- [ ] Payment flow tested in live mode (small test order)  
- [ ] Screenshots/screen recordings taken for documentation  

---

## Custom Sections

| Section | Purpose |
|--------|---------|
| `hero-video` | Full-width hero with image or video |
| `featured-collections-grid` | Evergreen, Trending, Unique collections |
| `interstitial-banner` | Full-width mid-page banner |
| `brand-story` | Editorial text + image block |

---

## File Structure (Key Additions)

```
sections/
  hero-video.liquid
  featured-collections-grid.liquid
  interstitial-banner.liquid
  brand-story.liquid

templates/
  page.about.json

assets/
  section-featured-collections.css
```

---

## Handover Notes

- Theme is built on Dawn; no locked sections  
- No required third-party code dependencies  
- All custom code is documented in this guide  
- Theme customizer is used for content and layout changes  
- Recommended: 1–2 rounds of revisions before launch  

---

## Support

For Shopify-specific help: [Shopify Help Center](https://help.shopify.com)
