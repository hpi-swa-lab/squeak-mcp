mcp-protocol
checkResult: anObject of: toolName

	^ anObject isDictionary
		ifTrue: [anObject]
		ifFalse: [SBMCPTool new errorResult: toolName , ': execute: must answer a successResult: or an errorResult:, not ' , anObject class name]