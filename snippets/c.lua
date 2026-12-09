return {
	{
		prefix = "main",
		body = "int main(void) {\n\t$0\n\treturn 0;\n}",
		desc = "Main function",
	},
	{
		prefix = "inc",
		body = "#include <${1:stdio.h}>",
		desc = "Include header",
	},
	{
		prefix = "fn",
		body = "${1:void} ${2:name}(${3:void}) {\n\t$0\n}",
		desc = "Function",
	},
	{
		prefix = "ptr",
		body = "${1:int} *${2:ptr} = &${3:value};",
		desc = "Pointer",
	},
	{
		prefix = "malloc",
		body = "${1:int} *${2:ptr} = malloc(${3:n} * sizeof(*${2:ptr}));",
		desc = "Dynamic allocation",
	},
}
