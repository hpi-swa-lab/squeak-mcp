mcp-protocol
handleToolsList: request id: id
	| tools |
	tools := self class definitionsFor: self class availableTools.
	^ self sendResult: request result: (Dictionary new at: 'tools' put: tools; yourself) id: id