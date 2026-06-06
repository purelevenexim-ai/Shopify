# Pureleven Shopify Theme

> Premium Shopify storefront for Pureleven — Kerala-sourced organic spices, honey, tea, coffee, and wellness products.

This repository contains the Shopify theme implementation for [pureleven.com](https://pureleven.com), including Liquid templates, design system, assets, and marketing configurations.

## Repository Structure

```
├── assets/           # CSS, JS, SVG icons, images (211+ files)
├── blocks/           # AI-generated Liquid blocks
├── config/           # Theme settings (settings_data.json, settings_schema.json)
├── design/           # Current design direction & rollout plan
├── design_book/      # Brand book, design tokens, implementation guide
├── layout/           # theme.liquid, theme-basil.liquid
├── locales/          # 51 locale JSON files for multi-language
├── screenshots/      # Storefront screenshots
├── sections/         # 82 Liquid sections (hero, product, cart, blog...)
├── SEO/              # SEO optimization documentation
├── seo_blog_drafts/  # Blog content drafts
├── snippets/         # 79 Liquid snippets
├── templates/        # 17 templates (index, product, collection, cart...)
├── scripts/          # Shopify admin sync & merchandising scripts
└── *.md              # Marketing, ads, tracking documentation
```

## Design System

The brand uses a premium organic aesthetic:

- **Primary**: Forest Green (`#1E4B43`) — trust, organic
- **Secondary**: Fresh Teal (`#4D9B93`) — wellness
- **Background**: Cream White (`#F8F5EE`)
- **Accents**: Terracotta, Honey Gold, Sage

See `design_book/BRAND_BOOK.md` and `design/README.md` for full details.

## Development

### Prerequisites
- Shopify CLI or Theme Kit
- Access to Pureleven Shopify store

### Local Development
```bash
# Watch for changes and sync to Shopify
shopify theme dev
```

## Deployment

Deploy scripts are in the root directory:
- `deploy.sh` — Full theme deploy
- `deploy-live.js` — Live deployment
- `deploy-cart-cro.js` — Cart CRO deploy

## Related Repositories

- **CRM**: [purelevenexim-ai/Ai-Training-CRM](https://github.com/purelevenexim-ai/Ai-Training-CRM) — Customer management, analytics
- **AI Training**: [purelevenexim-ai/Ai-training](https://github.com/purelevenexim-ai/Ai-training) — AI chatbot, Wabis messaging