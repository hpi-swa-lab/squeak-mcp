support
call: toolName
	"Answer the result as the client gets it."

	| content |
	content := SBMCPServer new
		callTool: toolName
		arguments: Dictionary new
		in: (SBMCPServer registryFor: {tool. SBMCPListCategoriesTool}).
	^ Json readFrom: (content first at: 'text') readStream