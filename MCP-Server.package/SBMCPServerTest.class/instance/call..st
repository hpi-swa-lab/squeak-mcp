support
call: toolName
	"Answer the result as the client gets it."

	| content |
	content := SBMCPServer new
		callTool: toolName
		arguments: (Dictionary new at: 'expression' put: '3 + 4'; yourself)
		in: (SBMCPServer registryFor: {tool. SBMCPEvaluateTool}).
	^ Json readFrom: (content first at: 'text') readStream