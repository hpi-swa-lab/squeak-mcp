mcp-protocol
handleToolsCall: request params: params id: id
	| toolName arguments registry |
	toolName := params at: 'name' ifAbsent: [''].
	arguments := params at: 'arguments' ifAbsent: [Dictionary new].

	registry := self class registryFor: self class availableTools.
	(registry includesKey: toolName)
		ifFalse: [^ self sendError: request code: -32602 message: 'Unknown tool: ', toolName id: id].

	^ self
		sendToolResult: request
		content: (self callTool: toolName arguments: arguments in: registry)
		id: id