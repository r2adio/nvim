return {
	{
		prefix = "req",
		body = "local ${1:module} = require('${2:module}')",
		desc = "Require module",
	},
	{
		prefix = "lf",
		body = "local function ${1:name}(${2:args})\n\t$0\nend",
		desc = "Local function",
	},
	{
		prefix = "pr",
		body = "print(${1:value})",
		desc = "Print",
	},
	{
		prefix = "fori",
		body = "for ${1:i} = ${2:1}, ${3:10} do\n\t$0\nend",
		desc = "Numeric for loop",
	},
}
