# blocks_template

WordPress Full-Site Editing (FSE) template with a block theme and custom block plugin.

## Stack

- WordPress (latest), FSE/block theme
- `hello-blocks` custom block plugin (scaffolded with @wordpress/create-block)
- Lando: PHP 8.3, nginx, MariaDB 10.6, Node 22

## First-Time Setup

```bash
lando start
bash scripts/setup.sh
```

## Commands

```bash
lando start           # Start environment
lando stop            # Stop environment
lando wp <cmd>        # WP-CLI
```

## Local URL

http://blocks-template.lndo.site
Admin: http://blocks-template.lndo.site/wp-admin (admin / admin)

## Structure

- `src/themes/blocks-theme/` — FSE block theme (committed)
  - `theme.json` — design tokens and settings
  - `templates/` — block templates (index, single, page)
  - `parts/` — reusable template parts (header, footer)
- `src/plugins/hello-blocks/` — custom block plugin
  - `src/` — block edit/save source
  - `build/` — compiled output (committed)
- `wordpress/` — WP core (NOT committed)

## Block Development

```bash
cd src/plugins/hello-blocks
npm install
npm run start    # watch mode
npm run build    # production build
cp -r . ../../../wordpress/wp-content/plugins/hello-blocks/
```

## FSE Theme Editing

Edit template files in `src/themes/blocks-theme/templates/` and `parts/`, then copy to WordPress:

```bash
cp -r src/themes/blocks-theme wordpress/wp-content/themes/
```

Or edit directly in the WordPress Site Editor and export.
