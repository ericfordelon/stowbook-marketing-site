import { defineCollection, z } from "astro:content";
import { glob } from "astro/loaders";

// Blog posts: Markdown in src/content/blog. `draft: true` keeps a post off the live site.
const blog = defineCollection({
	loader: glob({ pattern: "**/*.md", base: "./src/content/blog" }),
	schema: z.object({
		title: z.string(),
		description: z.string(),
		date: z.coerce.date(),
		draft: z.boolean().default(false),
		category: z.enum(["home", "storage", "small-business"]),
		image: z.string().optional(),
		// Describes the feature image for search engines and screen readers.
		imageAlt: z.string().optional(),
		// "Photo: Name, Pexels" with a link, shown under the feature image.
		imageCredit: z.string().optional(),
		imageCreditUrl: z.string().url().optional(),
	}),
});

export const collections = { blog };
