return {
	main = "#include <stdlib.h>\nint main(void) {\n\t$0\n\treturn EXIT_SUCCESS;\n}",
	fn = "${1:void} ${2:name}(${3:void}) {\n\t$0\n}",
}
