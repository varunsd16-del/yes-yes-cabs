# YES YES Cabs — Astro Website

**Owner:** Surender · **Phone:** +91 98941 44500  
**Domain:** yesyescabs.com · **Location:** Tiruchirappalli, Tamil Nadu

---

## Quick start

```bash
# 1. Install dependencies
npm install

# 2. Run dev server (http://localhost:4321)
npm run dev

# 3. Build for production
npm run build

# 4. Upload /dist folder to Hostinger public_html
```

---

## Project structure

```
src/
  pages/
    index.astro              ← Homepage (/)
    about.astro              ← About us (/about)
    faq.astro                ← FAQ (/faq)
    contact.astro            ← Contact (/contact)
    services/
      outstation.astro       ← /services/outstation
      airport-taxi.astro     ← /services/airport-taxi
      local-rides.astro      ← /services/local-rides
      corporate.astro        ← /services/corporate
      tempo-traveller.astro  ← /services/tempo-traveller
    routes/
      trichy-to-chennai.astro
      trichy-to-madurai.astro
      trichy-to-bangalore.astro
      trichy-to-coimbatore.astro
      trichy-to-pondicherry.astro
      trichy-to-ooty.astro
      trichy-to-kumbakonam.astro
      trichy-to-kodaikanal.astro
  components/
    SEOHead.astro            ← Meta tags + JSON-LD schema
    Header.astro             ← Sticky red navbar
    Footer.astro             ← Links + contact + WhatsApp
    BookingForm.astro        ← WhatsApp booking form
    WhatsAppFloat.astro      ← Fixed WhatsApp button
  layouts/
    BaseLayout.astro         ← Wraps every page
    RouteLayout.astro        ← Reused for all 8 routes
  styles/
    global.css               ← Brand colors, fonts, utilities
public/
  robots.txt
  favicon.svg
  images/                    ← Add your fleet photos here (WebP)
```

---

## Deploying to Hostinger

1. Run `npm run build` — creates `/dist` folder
2. Log in to Hostinger hPanel
3. Go to File Manager → public_html
4. Upload ALL contents of `/dist` folder
5. Your site is live at yesyescabs.com

---

## Things to update before going live

### 1. Phone number
Already set to `+91 98941 44500` everywhere. Double-check in:
- `src/components/Header.astro`
- `src/components/Footer.astro`
- `src/components/BookingForm.astro`
- `src/components/WhatsAppFloat.astro`
- `src/pages/contact.astro`

### 2. Google verification
In `src/components/SEOHead.astro`, replace:
```
content="YOUR_GOOGLE_VERIFICATION_CODE"
```
with your actual code from Google Search Console.

### 3. Google review link
In `src/pages/index.astro`, replace:
```
https://g.page/r/YOUR_GOOGLE_PLACE_ID/review
```
with your actual Google Business Profile review link.

### 4. Add real fleet photos
- Take good photos of your Sedan, SUV, Innova, Tempo Traveller
- Convert to WebP format (use squoosh.app — free)
- Upload to `public/images/`
- Update image references in `index.astro`

### 5. Add your address
In `src/components/SEOHead.astro` and `src/pages/contact.astro`:
- Replace "Trichy" with your exact street address

### 6. Google Maps embed
In `src/pages/contact.astro`, update the iframe src with your exact business location.

---

## SEO checklist — do these after launch

- [ ] Submit sitemap to Google Search Console: https://yesyescabs.com/sitemap-index.xml
- [ ] Claim Google Business Profile (maps.google.com)
- [ ] Add 20+ fleet photos to Google Business Profile
- [ ] Set primary category: "Taxi service"
- [ ] Set secondary categories: "Airport shuttle", "Car rental"
- [ ] Enable WhatsApp on Google Business Profile
- [ ] Set hours: Monday–Sunday, Open 24 hours
- [ ] Add all 8 routes as services in GBP
- [ ] List on JustDial: justdial.com
- [ ] List on Sulekha: sulekha.com
- [ ] List on IndiaMART
- [ ] Start collecting Google reviews (ask every customer after ride)
- [ ] Post weekly updates on Google Business Profile

---

## Local SEO keywords targeted

| Page | Primary keyword |
|------|----------------|
| Homepage | cab service trichy, taxi tiruchirappalli |
| Outstation | outstation cab trichy, trichy outstation taxi |
| Airport taxi | trichy airport taxi, trichy airport cab |
| Local rides | local cab trichy, cab near me trichy |
| Corporate | corporate cab trichy, employee transport trichy |
| Tempo traveller | tempo traveller trichy, group cab trichy |
| Trichy-Chennai | trichy to chennai cab, trichy chennai taxi |
| Trichy-Madurai | trichy to madurai cab, trichy madurai taxi |
| All route pages | [city] to [city] cab fare, [city] taxi |

---

## WhatsApp booking — how it works

The `BookingForm.astro` component:
1. Customer fills form (from, to, date, time, car type, name, phone)
2. Clicks "Book via WhatsApp"
3. JavaScript builds a pre-formatted message with all details
4. WhatsApp opens with the message ready to send to +91 98941 44500
5. Customer hits send — you receive the complete booking details
6. You reply to confirm and share driver details

**No backend, no database, no server required.**

---

## Brand colors

| Color | Hex | Used for |
|-------|-----|----------|
| Red | `#c0161c` | Primary brand, navbar, buttons, headings |
| Red dark | `#9b1010` | Hover states |
| Red light | `#fef2f2` | Card backgrounds, icon backgrounds |
| Yellow | `#ffe066` | Logo accent, hero highlights |
| Dark | `#1a1a1a` | Footer background, body text |
| Gray | `#6b7280` | Secondary text |

---

**Built with Astro 4 · Static output · Zero JavaScript by default · PageSpeed 95+**
