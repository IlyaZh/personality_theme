# Changelog

## 1.0.8

### Fixes
- Fixed Ghost NQL filter error (`tag:+id:-`) on posts in `post.hbs` by wrapping the Related Posts block in `{{#post}}` and checking `{{#if primary_tag}}`

## 1.0.7

### Features & Changes
- Updated blog category from `mainstream` to `systems-internals` in `routes.yaml` and templates
- Updated links for the `thoughts` section
- Added `Makefile` to sync and merge updates from the upstream template repository

### Maintenance
- Updated GitHub Actions workflow (`deploy-theme.yaml`) to latest action versions
- Removed unused `fs` dependency and updated `package-lock.json`
- Updated personal data and experience in `data.json`

## 1.0.6

### Features & Fixes
- Updated header structure in `page.hbs` and added font variables in CSS
- Enhanced footer template with scroll-to-top functionality and updated favicon handling
- Removed static education block and refactored personal/resume content in `data.json`
- Added template usage and upstream sync instructions in `README.md`

## 1.0.5

### Features
- Home page is no longer hardcoded; now generated at build time from `data.json` using the template engine

## 1.0.4

### Features
- Added custom favicon upload option in theme settings under "Customization Options"
- Users can now upload their own favicon through Ghost Admin interface
- Fallback to default favicon.svg if no custom favicon is set

## 1.0.3

### Security Fixes
- **Moved Formspree endpoint**: Now configurable via Ghost Admin custom settings (`formspree_endpoint`)
- **Enhanced form security**: All form endpoints now configurable through Ghost Admin

### Configuration
- Added `formspree_endpoint` to custom settings in `package.json`
- Formspree endpoint now uses `{{@custom.formspree_endpoint}}` instead of hardcoded URL

## 1.0.2

- Just add screenshots

## 1.0.1

### Responsive and UX fixes
- Fixed horizontal overflow on mobile
- Aligned stats block with About text; improved spacing and layout
- Increased stats card width and padding for readability, while preserving compact mobile layout

## 1.0.0

### URL Architecture (Routing)
- Home: `/` (static `index.hbs`)
- Blog: `/blog/` (channel on `home.hbs`)
- Categories: `/blog/<category>/` (e.g., `mainstream`, `growth`, `projects`, `thoughts`)
- Posts: `/{slug}/` (all posts except microblog)
- Thoughts microblog:
  - Feed: `/blog/thoughts/` (template `thoughts`)
  - Posts: `/thoughts/{slug}/`
- Taxonomies: `tag: /tag/{slug}/`, `author: /author/{slug}/`

### Features
- Unified navigation via `{{> navigation}}` with proper active states on blog and categories
- Hero sections with consistent gradient styling and clear CTAs (incl. “Get in Touch”)
- Native Ghost Search via `data-ghost-search` trigger
- Error page (`error.hbs`) with helpful actions, search, and recent posts
- Thoughts microblog layout: vertical list, no images, full content, clean `.prose` typography
- Polished cards and UI: hover effects, badges, improved post and recommendations cards
- Subscription: Ghost Members form with success/error messaging
- Recommendations block with fallback avatars
- Theme toggle with persistence via `localStorage`
- Single source of truth for resume links via `@custom.resume_link`
- “Back to top” button positioned to avoid overlap with Subscribe
- Theme customization exposed via `custom.*` in `package.json` for Admin control
- SEO/OG/Twitter dynamic meta in `default.hbs`
- Styling: Tailwind + daisyUI, consolidated utilities, built `assets/css/screen.css`