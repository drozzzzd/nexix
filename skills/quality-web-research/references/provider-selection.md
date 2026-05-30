# Provider Selection

Use generic web search first for broad discovery.

Prefer Tavily-specific tools when available and when you need:

- search depth
- topical filtering
- domain include/exclude
- time filters
- URL extraction

Prefer Exa when available and when you need:

- semantic search
- extracted highlights
- full-text or summary-rich retrieval
- documentation or research recall beyond keyword search

Prefer normal fetch for:

- ordinary static pages
- readable extraction
- transparent fetching with safety controls

Prefer Camofox browser tools when available and when:

- search/fetch/opened pages hit anti-bot, CAPTCHA, Cloudflare, or automation detection
- the page requires JavaScript rendering or interaction
- the user explicitly asks to browse, inspect, click, search in a browser, or capture a browser screenshot

Use `camofox_create_tab`, then `camofox_snapshot`; use `camofox_navigate` for follow-up searches or URLs. Do not import cookies or use logged-in sessions unless the user explicitly authorizes that separate risk.

Prefer Firecrawl-related paths when available and when:

- normal fetch fails
- the page is JS-heavy
- the site is bot-protected
- extraction quality matters more than raw transparency

Prefer browser only when:

- interaction is required
- content is hidden behind JavaScript, navigation, or login
- fetch/extract is inadequate

When browser is needed, use Camofox as the browser. Do not use the built-in Chromium browser as the normal research browser.

Do not assume a provider is configured. If a preferred provider is unavailable, use the best available OpenClaw web tools and report provider limitations only when they affect the answer.
