return {
	req = "local ${1:mod} = require('${2:module}')$0",
	fn = "local function ${1:name}(${2:args})\n\t$0\nend",
}
