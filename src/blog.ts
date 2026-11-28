// Blog categories: one per post (`category:` in the post's front matter).
export const categories = [
	{ slug: "home", label: "Home & family", blurb: "Finding things at home, and sharing the map with everyone you live with." },
	{ slug: "storage", label: "Storage & safekeeping", blurb: "Storage units, attics, and the list you'll want if you ever need to make a claim." },
	{ slug: "small-business", label: "Small business", blurb: "When the business lives in your garage, your truck or your rental units." },
] as const;
export type CategorySlug = (typeof categories)[number]["slug"];
export const categoryOf = (slug: string) => categories.find((c) => c.slug === slug)!;
export const fmtDate = (d: Date) =>
	d.toLocaleDateString("en-US", { month: "long", day: "numeric", year: "numeric", timeZone: "America/Los_Angeles" });
