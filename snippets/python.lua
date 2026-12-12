return {
	def = "def ${1:function_name}(${2:args}):\n\t$0",
	class = "class ${1:ClassName}:\n\tdef __init__(self${2:, args}):\n\t\t$0",
	ifmain = 'if __name__ == "__main__":\n\t$0',
}
