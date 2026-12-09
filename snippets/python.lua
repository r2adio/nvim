return {
	{
		prefix = "def",
		body = "def ${1:function_name}(${2:args}):\n\t$0",
		desc = "Function definition",
	},
	{
		prefix = "class",
		body = "class ${1:ClassName}:\n\tdef __init__(self${2:, args}):\n\t\t$0",
		desc = "Class definition",
	},
	{
		prefix = "ifmain",
		body = 'if __name__ == "__main__":\n\t$0',
		desc = "Main guard",
	},
	{
		prefix = "imp",
		body = "import ${1:module}",
		desc = "Import module",
	},
}
