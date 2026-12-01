// @ts-check
import { defineConfig } from "astro/config";
import sitemap from "@astrojs/sitemap";

import cloudflare from "@astrojs/cloudflare";

// https://astro.build/config
export default defineConfig({
	site: "https://stowbook.com",
	// Apple asks for a Support URL; the help page is it.
	redirects: { "/support": "/help" },
	integrations: [sitemap({ filter: (page) => !page.includes("/l/") })],
	adapter: cloudflare({
		platformProxy: {
			enabled: true,
		},
	}),
});
