require("feed").setup({
	feeds = {
		tech = {
			{ "https://news.ycombinator.com/rss" },
			{ "https://techcrunch.com/feed/" },
			{ "https://aws.amazon.com/blogs/aws/feed/" },
		},
	},
})
