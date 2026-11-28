import rss from "@astrojs/rss";
import { getCollection } from "astro:content";

export async function GET(context) {
	const posts = (await getCollection("blog", (p) => !p.data.draft))
		.sort((a, b) => b.data.date.valueOf() - a.data.date.valueOf());
	return rss({
		title: "Stowbook blog",
		description: "Notes on keeping track of the things in your home.",
		site: context.site,
		items: posts.map((p) => ({
			title: p.data.title,
			description: p.data.description,
			pubDate: p.data.date,
			link: `/blog/${p.id}/`,
			categories: [p.data.category],
		})),
	});
}
