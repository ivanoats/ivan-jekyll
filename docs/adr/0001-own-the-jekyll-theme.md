# ADR 0001. Own the Jekyll theme for ivanstorck.com

**Status** Implemented on the preview branch, pending cutover review.

**Date** 2026-12-04

## Decision

Build a small Jekyll theme in this repository. The site will own its Liquid layouts, HTML, component styles and navigation behavior. Verdant will continue to supply design tokens and the theme preference script. Keep Jekyll, kramdown and the Netlify build. Consider packaging the theme as a gem if a second site needs the same layouts and someone will maintain releases.

## Why consider this now?

The Sass warnings exposed a dependency that already affects everyday edits. The site defines its typography and colors through Verdant, passes light values into Minimal Mistakes at compile time, then overrides theme selectors so readers can switch color schemes at runtime. It also maintains its own head, hero, author profile, sharing links and script includes. Changing a component can require tracing the local override, the gem template and the compiled cascade.

The current build works. Minimal Mistakes 4.28.1 still uses Sass imports, and suppressing the import deprecation also hides new imports in site code. Removing warnings alone would be a poor return on a theme rewrite. The reason to take ownership is to make the markup and styles for the components we actually publish maintainable together. [Sass import deprecation](https://sass-lang.com/documentation/breaking-changes/import/)

## Alternatives

| Option | Benefit | Cost or limitation |
| --- | --- | --- |
| Keep Minimal Mistakes and the existing overrides | Lowest immediate effort. Upstream continues maintaining layout and accessibility fixes. | A future Sass migration upstream could resolve the warnings. Our templates and styles would still depend on upstream markup. |
| Fork Minimal Mistakes | Preserves the current rendering and gives us control over the Sass migration. | We would maintain the full theme, its bundled scripts and decisions about which upstream fixes to merge. |
| Own a site-local theme | Limits the code we maintain to this site's publishing needs. Layout and component changes can ship together. | We take responsibility for responsive navigation, accessible interactions, post presentation and metadata. Smaller downloads are a hypothesis to measure. |

## Migration

1. **Capture the baseline.** Build the same content revision with `bundle exec rake build_prod`. Save the generated URL list, metadata and screenshots for the homepage, a standalone page, both `/blog/` and `/blog/page2/`, a recent illustrated post and an older technical post. The current production build emits 53,787 bytes of fingerprinted CSS and a 124,030-byte theme script, measured on disk before transfer compression.
2. **Replace the layouts on a preview branch.** Start with a shared `default` layout. Keep `single` for posts and standalone pages, including the homepage, and `home` for the paginated blog. Reuse the responsive images, local icons and Verdant preference handling. Write component CSS against Verdant custom properties and use Sass modules for generated tokens. Jekyll's local layout overrides let us exercise each replacement while the gem still supplies the rest. [Jekyll theme resolution](https://jekyllrb.com/docs/themes/)
3. **Remove the dependency and test a clean build.** The local head still calls the gem's `seo.html`, and the scripts include still requests its `main.min.js`. Replace the behavior readers use and remove those references. Declare `jekyll-paginate`, `jekyll-sitemap` and `jekyll-gist` directly while they remain enabled. Remove the theme gem, its configuration and the Sass warning suppressions. Build from an empty output directory so an old asset cannot conceal a missing dependency. Retain PurgeCSS and fingerprinting through cutover.

## Cutover criteria

- Compare the two builds of the same revision. Existing page and post URLs resolve, including category-prefixed permalinks. Pagination reaches the same posts. Canonicals, Open Graph metadata, feed entries and sitemap URLs match the baseline where expected.
- Review a Netlify preview on narrow and wide screens. Check keyboard access to navigation, visible focus, responsive hero images, highlighted code, archive notices and post sharing. Verify System, Light and Dark, persistence after reload, high contrast and the system-color fallback with JavaScript disabled.
- Run the production build with Sass deprecations visible. Confirm each rendered page loads its fingerprinted stylesheet and requests no missing theme assets. Compare compressed CSS and JavaScript bytes on the same pages before claiming a transfer saving.

Keep production on Minimal Mistakes until the preview passes. If the migration requires maintaining more theme behavior than the site can support, retain the current theme and revisit after an upstream release. If a regression reaches production, restore the previous Netlify deploy and revert the cutover in Git.
